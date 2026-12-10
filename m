Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917100;
	b=qndP2cEZ9sH+G4BfVhnzYCLSlSMyAshnfHowa5WaPaLqIr3LazwViR0p08h+/NTGrs+A
	 kQ3o1zQ6DN6sLzsMwryygpllg8KbjQ8yUcv/HTF51NbODzdvEcoUmBWH5jQ5KFJX8hLRk
	 ZkUIrEcsvgFYrvDiI5aB2kKDLmebULfyb8WvPk67Wmf7KXRr9g3tqoVOqkR0CUbRHiD2C
	 qLpuMpZ3fKctzCV7j56Bsglp4t5+ZxG58VZO3BGJVfXzA/aIm/Cag3kuaIgcCYkl7LGTZ
	 pCWd8ZkxR46sfrcT6XhTF7YwYT0U5BMxZH6VJs668obCcU9+OdnDCNi4HiKjmcoHcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VVtVF7gZHBDvXazhoQcUKhc29inaEBnDppu79FZDO0g=;
	b=uT3Wi5i1y/9//P3PQW8euRNrDpSDC/eP+CsVJqvggllBu65hxMqrsAf1/dc+eTuoxUtu
	 eiOodnhBOG0gfa0/AUEnLLYusc3RTCfjnxEYVa0XayFyCwHLkj3VxFf4VdZPrwIh6ycyD
	 9y6LXvBa+R04pDAGDxHnggdS8DGBJrreJeGKU16vf0OYK03yI57oZK6nGba7GNffuTpM8
	 w2qF7mAe9oKO2caQv01DbcDYmgZhpqgnfMRqtTZtHhly4BTuNPVzGb+FXAwsRGbB34bW7
	 ViPnXCYcaMuAu2+iG8uwoIQOBePnQhgpaw949brDaeIPQwaADXWg9v0KvnTfM9H7Buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="eU/nkyZM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03FE606A325;
	Thu, 10 Dec 2026 15:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eU/nkyZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41D321F0092B;
	Thu, 10 Dec 2026 15:38:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917099;
	bh=VVtVF7gZHBDvXazhoQcUKhc29inaEBnDppu79FZDO0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eU/nkyZM1ooLrsuQ2gxGXzsB+ScYuZMGe7hC1qbwgBXFYKa1xvB8Xn0gKQnsJ0s5L
	 dcesC0BJwu7dhGMFORGkQpi9LkeqXmoNspsv7iqmhUC3r2BXqvjMVF1GS7J8TnpUhn
	 qbKfkYyVBU0uVapw1KrYNlglbGcu3ia/nIehCBjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ozan=20A=C4=9Fdepe=20 ?= <agdepeozan@gmail.com>,
	Serge Hallyn <serge@hallyn.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 111/443] user: dont let a chrooted task join a user namespace
Date: Thu, 10 Dec 2026 14:35:14 +0100
Message-ID: <20261210134022.981163438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Brauner <brauner@kernel.org>

commit 2f5b01184af4dc16db2beb0baef57daaba74ec19 upstream.

create_user_ns() refuses chrooted callers because CAP_SYS_CHROOT in the
new user namespace would let them chroot() their way out. Joining a user
namespace hands out the same capabilities but userns_install() never
checks. So a chrooted task can setns() into any user namespace owned by
its uid, e.g., one an unchrooted process of the same user created, and
escape. It doesn't need any capabilities for that and with pidfds it
doesn't need access to /proc either.

Refuse it unless the caller has CAP_SYS_CHROOT in its current user
namespace. Such a caller can chroot() its way out anyway and this way we
don't break root in a chroot that uses nsenter to join a user namespace.

Fixes: 3151527ee007 ("userns:  Don't allow creation if the user is chrooted")
Cc: stable@vger.kernel.org
Reported-by: Ozan Ağdepe (NullSecurityX) <agdepeozan@gmail.com>
Closes: https://lore.kernel.org/20261121193446.105396-1-agdepeozan@gmail.com
Link: https://patch.msgid.link/20261201-work-mount-empty_mntns_chroot-v1-1-070c96c234bc@kernel.org
Reviewed-by: Serge Hallyn <serge@hallyn.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/user_namespace.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1351,6 +1351,15 @@ static int userns_install(struct nsset *
 	if (current->fs->users != 1)
 		return -EINVAL;
 
+	/*
+	 * Joining grants CAP_SYS_CHROOT in @user_ns, which lets a chrooted
+	 * caller leave its chroot. Ask for CAP_SYS_CHROOT in the caller's
+	 * user namespace then, like chroot() does.
+	 */
+	if (current_chrooted() &&
+	    !ns_capable(current_user_ns(), CAP_SYS_CHROOT))
+		return -EPERM;
+
 	if (!ns_capable(user_ns, CAP_SYS_ADMIN))
 		return -EPERM;
 


