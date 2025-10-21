;; SkillStack - Minimal Verifiable Micro-Credentials System
;; Core functionality: Issue NFT credentials with prerequisite validation

;; Removed non-essential error codes, kept only critical ones
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-CREDENTIAL-NOT-FOUND (err u101))
(define-constant ERR-ALREADY-ISSUED (err u102))
(define-constant ERR-PREREQUISITE-NOT-MET (err u103))
(define-constant ERR-NOT-ISSUER (err u104))

(define-constant CONTRACT-OWNER tx-sender)

;; NFT Definition
(define-non-fungible-token skill-credential uint)

;; Single counter for all token IDs
(define-data-var token-counter uint u0)

;; Minimal credential type: name, prerequisite, issuer
(define-map credential-types
  { type-id: uint }
  {
    name: (string-ascii 50),
    prerequisite: (optional uint),
    issuer: principal,
    active: bool
  }
)

;; Simplified issued credentials: holder, type, issuer only
(define-map issued-credentials
  { token-id: uint }
  {
    holder: principal,
    type-id: uint,
    issuer: principal
  }
)

;; Track which credentials a user has earned
(define-map user-credentials
  { holder: principal, type-id: uint }
  { earned: bool }
)

;; Minimal issuer tracking
(define-map authorized-issuers
  { issuer: principal }
  { active: bool }
)

;; Read-only: Get credential type
(define-read-only (get-credential-type (type-id uint))
  (map-get? credential-types { type-id: type-id })
)

;; Read-only: Check if user has credential
(define-read-only (has-credential (holder principal) (type-id uint))
  (default-to false
    (get earned (map-get? user-credentials { holder: holder, type-id: type-id }))
  )
)

;; Read-only: Check if issuer is authorized
(define-read-only (is-authorized-issuer (issuer principal))
  (default-to false
    (get active (map-get? authorized-issuers { issuer: issuer }))
  )
)

;; Read-only: Get NFT owner
(define-read-only (get-owner (token-id uint))
  (nft-get-owner? skill-credential token-id)
)

;; Admin: Add authorized issuer
(define-public (add-issuer (issuer principal))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (map-set authorized-issuers { issuer: issuer } { active: true })
    (ok true)
  )
)

;; Admin: Create credential type
(define-public (create-credential-type
    (name (string-ascii 50))
    (prerequisite (optional uint)))
  (let ((type-id (+ (var-get token-counter) u1)))
    (asserts! (is-authorized-issuer tx-sender) ERR-NOT-ISSUER)
    (map-set credential-types
      { type-id: type-id }
      {
        name: name,
        prerequisite: prerequisite,
        issuer: tx-sender,
        active: true
      }
    )
    (var-set token-counter type-id)
    (ok type-id)
  )
)

;; Issue credential with prerequisite validation
(define-public (issue-credential
    (holder principal)
    (type-id uint))
  (let ((token-id (+ (var-get token-counter) u1))
        (cred-type (unwrap! (get-credential-type type-id) ERR-CREDENTIAL-NOT-FOUND)))
    (asserts! (is-authorized-issuer tx-sender) ERR-NOT-ISSUER)
    (asserts! (not (has-credential holder type-id)) ERR-ALREADY-ISSUED)
    
    ;; Validate prerequisite if it exists
    (match (get prerequisite cred-type)
      prereq-id (asserts! (has-credential holder prereq-id) ERR-PREREQUISITE-NOT-MET)
      true
    )
    
    ;; Mint NFT and record credential
    (try! (nft-mint? skill-credential token-id holder))
    (map-set issued-credentials
      { token-id: token-id }
      {
        holder: holder,
        type-id: type-id,
        issuer: tx-sender
      }
    )
    (map-set user-credentials
      { holder: holder, type-id: type-id }
      { earned: true }
    )
    (var-set token-counter token-id)
    (ok token-id)
  )
)
