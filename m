Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435658;
	b=Dkj+14RZH+Ers62npZ+qQN4QkNVnAQy5U0Ln5/l4os7V0pNjFI7rltM/+v/1oLOr+Amj
	 dl8DEMYeSjmYj6ZvMGRZLWoiwvO1/KigXYZvTfuuL8ZPY182zD2WfeGPzuZaozGSPU5zr
	 0XaK+0tyv1zo/Nwz7XvrU1oyqFxz5XyRValMR30CMf3rBIUCuzX804He6T0QVfDRbseFH
	 Pz5Lrlp9hDw3qkha2mDlCeqnZ1OvsnzmGLqCxul+Sz4puxRsZjurnzGRo6Q1wiHAqojFk
	 8DTv9C8hSSQRs7buPcOsJb9LK145oRTPRlbkS2zmHZjFCRBIBD91PlDHdfu9UWMmr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iLUHlTNHQ/TfcXxfGzbMlqCqnTLliIgy1bk9RkIVbNQ=;
	b=OBFtXu0He8aXBIVdZeshnfc55CSKgwladcOG+Osv7QQGjD5nortvnz5fXz6+Uip0PbDZ
	 FtnzMSLMBVoCBVATppm1nJYMJkpv4cTfjtIIQiohADaSuk1buH+BuX44OZy7LosbS3ReE
	 Uz6hzVGoCjsnMhWevqeGmbtzNf37LpDTs5WSVuHx4Mm4P726OzoU8N1gO8296pL735Ol4
	 9o1F7HqVBBZ/i9jivgsrdrVRoTGtlhvsrKn4fQrEj6x/3mQ2BXtZqltiQQB+IRRH1Qabv
	 ooLzDwQyFFaMs4BgOLCuZJAqH+qwLb21kR4oDnqpJK3MiF0hE1hh+QZcrN/EVE9AqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HtuIijvQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A358606A31D;
	Wed, 16 Dec 2026 15:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HtuIijvQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0E81F00936;
	Wed, 16 Dec 2026 15:40:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435658;
	bh=iLUHlTNHQ/TfcXxfGzbMlqCqnTLliIgy1bk9RkIVbNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtuIijvQViy5Lp43YORD+1jTh9LutcT3dxGs6dgz/Eev6Aysfto4ninQZpA6iVHwe
	 Mi3fOhqm5CigZY+Kx0qzWfwbYhtWZV8iui+nHxH+zPc479HfDdEwXcW9+V0hZCTYhG
	 fX8Om2nqor+uyNNyrlhL9MaxEdcGNIQc9kVlvRzQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	Serge Hallyn <serge@hallyn.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Micah Morton <mortonm@chromium.org>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 7.3 0776/1124] safesetid: use real GID for GID policy lookup
Date: Wed, 16 Dec 2026 15:48:37 +0100
Message-ID: <20261216145402.243962723@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


