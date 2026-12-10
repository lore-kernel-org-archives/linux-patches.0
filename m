Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915835;
	b=QNC9dEMLthgbjMKNcqo8fvTjBAU8J9Ge2aeuwDTHbLy1izFLBq7RP8Ar2LKcOTl07FkE
	 pmvMzRRRs3T7bqlMvWZb7BmgoQBDhsiSWjESRXFaBuXU8M862PJW52pXAtrx2zysYLA6Z
	 vCJbdGePQdBRVwubzYb0VpVN5aT+1yLxoxVyoz5k23vUIiMLLSYX8/RuwU6uQ+Q3/f7yR
	 V95cqLN7G7jSwtFdkTzJT4JW6aqZxP/sLb9kujw3MHjFFwLGYtggmX494SZa1yJ0NwXrg
	 5cUq1zy5T3WrT1aNczI3ex4qlXqKpAu1raB7NZjosUJPqcZUcn9ZRVBg2SjpiZEdFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lklnaf4IJQHjGFS4T1O0oWX7KQCDCb1zq48PlpTR5K0=;
	b=BvN10IFEGOJ4FwfeR+fcUSiwQA9mug8rfCRTphufIXR9a874eQ+av0Owat3RMJet6ePA
	 QRKWIxCindP5tShrAam1nC/wlH/wsPUO3rK35jOaHYh9Rg9pYny4Scjsx8LWQj7RWt9hH
	 ol8OwG9ZhqSfu3vn5piNGCfp+iv3U/HmqCmhL+PFxXK5ICxUAt5VYAm6+2bcJS2W6OWmf
	 V5Tpjx7BFFdEHvAHSETY0EVQTuvOzg0XqbpYk6g0AZZqkE8ltQZyZaybzU3VbBt+XlHBp
	 ZKdaqfKMhQIGj+h7FnsbsZ+TDjdXgO2t9foPZ69Ec2pW//gtcNyEbXKMf37Lo/pEHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nW/PauNK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5E2606A327;
	Thu, 10 Dec 2026 15:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nW/PauNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEC51F0092B;
	Thu, 10 Dec 2026 15:17:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915835;
	bh=Lklnaf4IJQHjGFS4T1O0oWX7KQCDCb1zq48PlpTR5K0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nW/PauNKxueGipjj1PExcYdAQv+oZaoEO1ljeL3lfGIWh2h03SZBtlqX9hMsFl2X4
	 Iry4+NmWGJXtSNtWtmGX5nWIlP8HgjmLfFTjImVW64e8KjGgUyv6lW4y9q1VxfGDHX
	 0AC6LO01SDRyK+YwtOMD8rKGqI2z8pXtnj/JwPto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ozan=20A=C4=9Fdepe=20 ?= <agdepeozan@gmail.com>,
	Serge Hallyn <serge@hallyn.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.6 144/502] user: dont let a chrooted task join a user namespace
Date: Thu, 10 Dec 2026 14:34:52 +0100
Message-ID: <20261210134027.028932706@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


