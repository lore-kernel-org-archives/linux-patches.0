Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910472;
	b=B95mDcjRc+MBNrL2ftwREz1ugQ1+O/y6MGGy6znIKuIENamtv4rY1LOW+I2ZaLvUyLGs
	 sVtJpSDiIQTAzdpoiyiwDn6v3tDoyB26UvMcNp18PrQgaxwi7+VUr22fsBpfBhiakSDGC
	 awwsnmZZM56Il0X35chTkj8JgJc8KssC6aC8FKNNyXQ4xdpM8Lxdc2I3OFF2x7EipZhkK
	 0XHNne45K8GxKPQ7RFwz/2Yjzv5u3iuOjRYQ4FxXCv1qDo6d8++RhebxtTNa6eIcBFSib
	 x54V8/UK/+Gq1GXspveW1srwOfyrqAH254iorCLJdaE1nZ/zKXM3FMP1EGsWlE0i3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2GPDusqwttliipZ30UVNbqElOxLPurxOF6Qm67o3tow=;
	b=SVD+dHAKETYKmquHdm3RFTwdaZerlW5cI0lwhvSbf+lQAYnFjKElir66lrGnOY8K0aBD
	 nskoBt0txrU2JM7TqDjiTJWJ+S/8t0FnyY2m4mY1hCSc5SBQoqEJTEpBKoa8wf5z9G9dD
	 9jqLvUox3lGapcPD7+nvJdNoDexsteEnXc9QT4LRxNaXF48vEGTJPUl0kc3UqSdNmhjV1
	 yTZROVb3sBFvBvYceYuMfMjDWL6Wz+bog7eaCy5bP2deniV0jQxhXaUDGt9sg5LOmd5Ia
	 t41U/V0mH4mkMj6TZLPYqiX3ro25xL2EiEleKuXKpptybbMHcGQJQm8xdNftDcnlFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0I2WAeYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D21606A31A;
	Thu, 10 Dec 2026 13:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0I2WAeYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C721F00A04;
	Thu, 10 Dec 2026 13:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910472;
	bh=2GPDusqwttliipZ30UVNbqElOxLPurxOF6Qm67o3tow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0I2WAeYbnQdbB3b+Mneh8gFfO1mbtC17OwYVg992DJtliPKAlqAQU2PCcCJumf+/6
	 N1jtSx/rUQQJHagXQY2Pp6+9SnA3mjmmdDcIL7XQ+vXCbWtL13Fi6Va9mcV+yLowm5
	 gbdGyd56+g2dp1T+f3t01ENGrmrqBB41EKMGNct4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ozan=20A=C4=9Fdepe=20 ?= <agdepeozan@gmail.com>,
	Serge Hallyn <serge@hallyn.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 126/509] user: dont let a chrooted task join a user namespace
Date: Thu, 10 Dec 2026 14:34:33 +0100
Message-ID: <20261210134026.707805120@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1361,6 +1361,15 @@ static int userns_install(struct nsset *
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
 


