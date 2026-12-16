Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439334;
	b=cEXi4Uz2ljlPra7jluk3W1kYLf3qlwwVod3x6st1qjJdlXirv1UmDCje7apl8ILJVjur
	 3hl4LKUPj1a8sB2P8WqtB2rplbYzNQOR27igN7eCLptMpgVo4E5zZZPu93sq7EViNBjHf
	 JE/EKrv6+Cu+Ej1DKpm/wmANRApQEQlOJHgYRBV8dAG/oHypYdHsmlykOtAnprBMLROZA
	 SXjz330pxsmECIFJvLJHjcL/YUT7U0D9ACggmr8p+q/ShN+qJx6161kZ4ZWqHnb2YRw7X
	 U0eNg2lQMIpIFn5aRXXAnYKz4liKE57TPibNcokbMIKLedkll24IlINMpgkfZlL4Ybw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U5VWnyBsUYkEJzaCCLRovNA65UoEXjFWNYg408hwd/M=;
	b=N/yWWgRK3INeFgUGiReS3hG1I2Bu4owa6w5sNpPIljW95nw1Y73agH5LmxDPTU1phEms
	 ryixICckar4vY3a/D00seCRpEh7ZJEive2pQhvWWQ+pM+cCkuEQurioJjOY0P1jYIzDJi
	 6TUVFPfwoE2jej5i5OQFS8z7gLjDZjud2z0EINJ9SBFCwpZRe5jydktELLyM5CSaoa59E
	 rQPeu7FWJyLo8wkknLZsQjPB4Qfu3B9/Rft5eftdikUlg0RxcnUiZ3NIL+fGQdLs2rSow
	 18ZeSxnSP4tB5o2ljyV6Bsmjv48MA0zZqV+GHheSTmHFpxtb2ANfO7Vkc/8nxm62A6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l9DT9CBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D134606A31D;
	Wed, 16 Dec 2026 16:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l9DT9CBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A01EA1F01562;
	Wed, 16 Dec 2026 16:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439334;
	bh=U5VWnyBsUYkEJzaCCLRovNA65UoEXjFWNYg408hwd/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l9DT9CBacvUoP9iyZ1vqFZ/m9hllYPbinI8dzdUVd2OdKYGyH1Hi+Pla3RPOViwNX
	 NrcbPirM/gqc7dVMBNCG3ktBWLGwSKeJUSUzjhmyecBeydrpp8nKk3ASsCa/Oga7Vs
	 os438MyOQMkQ6Oa1MpsSS0ZQR3HoS32DbsB+PVIE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	Serge Hallyn <serge@hallyn.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Micah Morton <mortonm@chromium.org>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.18 660/986] safesetid: use real GID for GID policy lookup
Date: Wed, 16 Dec 2026 15:48:39 +0100
Message-ID: <20261216145344.718515680@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sung Byeongchan <tjdqudcks0424@naver.com>

commit 6fcbf4d870209160f85553f3c8dacef771cec0c0 upstream.

SafeSetID policies constrain the ID transitions available to a task for
each source ID.  id_permitted_for_cred() always builds that source key
from the old real UID, even when it is checking a GID transition.  If the
real UID and real GID differ, the policy attached to the real GID is
therefore missed and the lookup can return the unconstrained default.

On current mainline, a test task with real UID 1000, real GID 2000 and
only CAP_SETGID obtained non-allowlisted GID 2002 despite a 2000:2001 GID
policy.  The bypass reproduced for setgid(), setegid(), setregid(),
setresgid(), setfsgid() and setgroups() across three clean QEMU boots,
and enabled access to a synthetic group-protected resource.  This shows
a SafeSetID GID policy bypass and group privilege expansion; it does not
show direct UID 0 elevation or a universal local privilege escalation.

Build the source key from the old real UID for UID policy checks and the
old real GID for GID policy checks.  In three fixed-kernel boots, all
tested non-allowlisted transitions were blocked while the allowed target,
existing-ID, no-policy and UID-policy controls, and the existing SafeSetID
selftest continued to pass.

Cc: stable@vger.kernel.org
Fixes: 5294bac97e12 ("LSM: SafeSetID: Add GID security policy handling")
Assisted-by: OpenAI Codex
Signed-off-by: Sung Byeongchan <tjdqudcks0424@naver.com>
Reviewed-by: Serge Hallyn <serge@hallyn.com>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
Acked-by: Micah Morton <mortonm@chromium.org>
[PM: corrected the subject line]
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/safesetid/lsm.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/security/safesetid/lsm.c
+++ b/security/safesetid/lsm.c
@@ -148,13 +148,16 @@ static int safesetid_security_capable(co
 static bool id_permitted_for_cred(const struct cred *old, kid_t new_id, enum setid_type new_type)
 {
 	bool permitted;
+	kid_t source_id;
 
 	/* If our old creds already had this ID in it, it's fine. */
 	if (new_type == UID) {
+		source_id.uid = old->uid;
 		if (uid_eq(new_id.uid, old->uid) || uid_eq(new_id.uid, old->euid) ||
 			uid_eq(new_id.uid, old->suid))
 			return true;
 	} else if (new_type == GID){
+		source_id.gid = old->gid;
 		if (gid_eq(new_id.gid, old->gid) || gid_eq(new_id.gid, old->egid) ||
 			gid_eq(new_id.gid, old->sgid))
 			return true;
@@ -162,11 +165,10 @@ static bool id_permitted_for_cred(const
 		return false;
 
 	/*
-	 * Transitions to new UIDs require a check against the policy of the old
-	 * RUID.
+	 * Transitions require a check against the policy of the old real ID.
 	 */
 	permitted =
-	    setid_policy_lookup((kid_t){.uid = old->uid}, new_id, new_type) != SIDPOL_CONSTRAINED;
+	    setid_policy_lookup(source_id, new_id, new_type) != SIDPOL_CONSTRAINED;
 
 	if (!permitted) {
 		if (new_type == UID) {


