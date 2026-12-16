Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436601;
	b=i6WvXTwEb9Yoikq8Js2kRYUUtRKhNzesJPE88bB6GlRbeBMXvF0BfT+aQGZJUwjhg9fb
	 6zMmE8ihhU/R78YTyqrD1pITrDyFLkBKsDPC9sA24YPi39IzGLL6xgqb27FXgQeATMKfb
	 ABoa2ZsTKu47oqIroLQEwFJFEbLxpGA/+12vfwrv1Z2Gw+LY/c8baHEu0T+Sp8MR/t5S0
	 C7uTyqJPbqFkhKhlzs9aKdn1C0L+65MimdUp/F8R3mQgKvdjeeEEBfoBr2Rqt54ydugJs
	 bcFWxt7WRwGzsxVDap1bizvwG7/hTUpJSbYuaP7kv3PkVue5MxizIXRZgrjFF6KVFUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jZ3WrIM8bPC6gDqzzoVDYsPLI51nco3LI4SLNV0ulhs=;
	b=0a3rlbzUJruBl0l3u0DOLlzpELC43EKVpZ8g7yCHaM1vilRxkJOFxCqSTnGYjqsHc5FU
	 JKxa0qkRUkSj4ACCOhkqCGbXkm3PpGobh+1ojIGKk529goRYmbvV/b3CUYYU95vfFUhql
	 yv8oY9F0KYNuT5imXN80GRca81c1u0v1C0XrLDvmxNlX7adORWfuCNFaUIyrDJae/Lu9k
	 gn6sRiCrqa9VUC7HWizfrbhXvBVoiM/CIzIIsriUlBWDIUNA/PgPjv2nxAZDWvgOJzBqX
	 8U83weVKf2gqpnR/WrP4ZjKGZoQGQLJhU2wY4CeL86QC4UbIZzYz5nEZkPr0CosJuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XoLq0N50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A80606A322;
	Wed, 16 Dec 2026 15:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XoLq0N50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F421F01562;
	Wed, 16 Dec 2026 15:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436601;
	bh=jZ3WrIM8bPC6gDqzzoVDYsPLI51nco3LI4SLNV0ulhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XoLq0N50djGoTEhtXeza30ZSRaFtQHva4bLnbrnA3PDkqNDTqlVs3rXFPX2Hljx8A
	 3QWX137xxKC4s1U9y4w3PlajnpDuB1nVxpiAs8X7IT14K6jfAh9rRzFcQtQytkNQmk
	 7IcnM+wN3ApXBXq6fEGdis7EZYJKNJrHf7d/0yFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Vander Stoep <jeffv@google.com>,
	Paul Moore <paul@paul-moore.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1115/1124] lsm: Preserve full ioctl commands in audit records
Date: Wed, 16 Dec 2026 15:54:16 +0100
Message-ID: <20261216145410.806312549@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mickaël Salaün <mic@digikod.net>

[ Upstream commit eb221044db2d687be7253cd203df4ee648232c3b ]

Ioctl commands are unsigned int values, with their encoded direction and
size in the upper 16 bits.  However, struct lsm_ioctlop_audit keeps only
a u16, and the common audit formatter uses %hx.  This logs 0xc00ffeee as
0xfeee and makes distinct commands with matching low 16 bits
indistinguishable.

Change cmd to unsigned int and use %x.  Pass the full command through
ioctl_has_perm() as well.  Its driver and xperm values remain u8 values
derived from the same low 16 bits, so SELinux enforcement does not
change.  Commands that fit in 16 bits keep the same audit text.

Cc: Jeff Vander Stoep <jeffv@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Fixes: 671a2781ff01 ("security: add ioctl specific auditing to lsm_audit")
Signed-off-by: Mickaël Salaün <mic@digikod.net>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Stable-dep-of: cd045136b894 ("lsm: don't call d_path() when current->fs is NULL")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/lsm_audit.h |    2 +-
 security/lsm_audit.c      |    2 +-
 security/selinux/hooks.c  |    6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

--- a/include/linux/lsm_audit.h
+++ b/include/linux/lsm_audit.h
@@ -44,7 +44,7 @@ struct lsm_network_audit {
 
 struct lsm_ioctlop_audit {
 	struct path path;
-	u16 cmd;
+	unsigned int cmd;
 };
 
 struct lsm_ibpkey_audit {
--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -231,7 +231,7 @@ void audit_log_lsm_data(struct audit_buf
 			audit_log_format(ab, " ino=%llu", inode->i_ino);
 		}
 
-		audit_log_format(ab, " ioctlcmd=0x%hx", a->u.op->cmd);
+		audit_log_format(ab, " ioctlcmd=0x%x", a->u.op->cmd);
 		break;
 	}
 	case LSM_AUDIT_DATA_DENTRY: {
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3941,7 +3941,7 @@ static void selinux_backing_file_free(st
  * operation to an inode.
  */
 static int ioctl_has_perm(const struct cred *cred, struct file *file,
-		u32 requested, u16 cmd)
+		u32 requested, unsigned int cmd)
 {
 	struct common_audit_data ad;
 	struct file_security_struct *fsec = selinux_file(file);
@@ -4012,14 +4012,14 @@ static int selinux_file_ioctl(struct fil
 	case FIOCLEX:
 	case FIONCLEX:
 		if (!selinux_policycap_ioctl_skip_cloexec())
-			error = ioctl_has_perm(cred, file, FILE__IOCTL, (u16) cmd);
+			error = ioctl_has_perm(cred, file, FILE__IOCTL, cmd);
 		break;
 
 	/* default case assumes that the command will go
 	 * to the file's ioctl() function.
 	 */
 	default:
-		error = ioctl_has_perm(cred, file, FILE__IOCTL, (u16) cmd);
+		error = ioctl_has_perm(cred, file, FILE__IOCTL, cmd);
 	}
 	return error;
 }


