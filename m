Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445383;
	b=Xtw2M4x+TePqpqZ0pov/bIA3WMKhGO2uAbkUpmnEfYIa1RRPhoviiG19AOPImUddK294
	 QLqkyzyQ8U/fEK0aGXE5ADloxwj5lY0SiYkeY4BVxlWVCNnZKN+Al/XnFKxQXU2EiolIp
	 sXWKq1bVgQ8uAXCdJuD6PjFmWri/u9g9XTF8qZMTMq24yBx40xmuzok75c2V2VQzdX7Ds
	 hBTS8RqNpi716mLYNDB9ZvB4SaY02AsZzenjnM/gcxz/dI0Y4IcAMT5lAn5+xdBPujl9S
	 x6hjsD8fr1xJrXd2FgMFB0QRyvJJ6p0ukVdicql5QtM16fBO7NY4ENTt4RqmiRq8sCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3n5n6c9V5xLCvxZat/Z/dG+chpbnoK5bs4T0ON5IvBg=;
	b=F3yWFLSV9mcjzLC3IupqWJCFCnmZqQwFgbPDo/H2s0aAtEYz4o6ZliQ1h2RNlIq4VAA8
	 YXf8mD4CL/ezhjnvyuyDjPIBwvmr/oFYSzqyoSQkdNE+PEhEmGAYTD9/LjhruJ3jzdZkT
	 nV+4f3DpE3jJtqTHqwlqX4mNk12aw5P62iZfoQ1MLAe0PbbPN74bpvJDdGxfIZHCLBnen
	 +pPYccJcxETP73g/S/S8169NGd3FDN5wXxG6hlu4/2sXWl8B49xGa5KQWbU6lwykf+IY/
	 4RO/rL56wj8T23sT+QkuoW/NK2wPXBCG8NdDDjfgeKPG0QQDpdeTLk0L0HIxro2qqMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vEV3vKYf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 906D9606A31D;
	Wed, 16 Dec 2026 18:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vEV3vKYf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBF61F01562;
	Wed, 16 Dec 2026 18:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445383;
	bh=3n5n6c9V5xLCvxZat/Z/dG+chpbnoK5bs4T0ON5IvBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vEV3vKYfxFh1tCbSXBuxLTRpQ8HRvO3MT04KbOa/HiLrV04B+0KoR9/LcpmWHJu4/
	 EFN3MFa7svXKCkccIHHwWhxxUZc5YXmBdIz+NT72Dx+MV/7HggscK4bh3ncrBLhKl/
	 Xh2Z/ZVXzm+FsgogGMdlqq9YGlf6RobbB6iidR70=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	Serge Hallyn <serge@hallyn.com>,
	Guicai Ma <maguicai@kylinos.cn>,
	Micah Morton <mortonm@chromium.org>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.1 440/540] safesetid: use real GID for GID policy lookup
Date: Wed, 16 Dec 2026 15:51:37 +0100
Message-ID: <20261216145258.444777259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -147,13 +147,16 @@ static int safesetid_security_capable(co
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
@@ -161,11 +164,10 @@ static bool id_permitted_for_cred(const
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


