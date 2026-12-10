Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914166;
	b=Ewl4flEOFa8xDTjfb3+66AmkJrwRQNqSw6NK0gDztbs9W7zVLO1BXIM9E8Ogx1/KtJTl
	 2ptGYGTe9iQWe8rP3qIGV6aJ66imMxT4e5ckF9rTmnyQCVOY/Fye78Ct+53r4+Pwzir6X
	 1sndLAhdMFihC1SE4iZgVDbhV1Gg43+MiCHoQhWJe+P+iaVFdiTYAWfg+gK4NnOBvIzNw
	 NdoBATY06zgVd1A8ekjcEFrX5Y0xmXFJthyzFYFusKcd5dFtyhpeka+RXIht3CzWnU8aY
	 ki6v9XFzhTPg8A7tXLl2saUo60yc6dHpDYOYmboy40PMf5gS1LqPrE47HoC8r+cvqlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=woI/0ZsKm2gXoTXxvz0bBhsgCltfjFLx2HiQXGFLKW0=;
	b=BOEQpUGAjpjkqsDQxef/sSnlzsoYN7sybqI7j9ZARZS9e90SNmSBIXXet/fzFZBSa0aw
	 +7IdfjxLLL4nuoBuj4r5osGDZsihDAOWuqOws8kiAypFUxZf03EZdI/c848r2gDKeuZUs
	 /VSVviOl85DsO79tHNZJSvyTWyUV+g1WXqaylg3wyNhEGDxMDEGRafKt4AZdXmq54idNW
	 AD+PycWx07CrsHX9EDJ+W+J1OSgC+l5te/T/ge2HVlOgirLSQwzL+6Su2FfctPL6yHlqb
	 tvXl+2myV5DPgy7DdnGly7/fuMMP9iw1rjhjp1npUGPM1g5QuJ1LgSIBIYVvO+SqroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lMGHkNt3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F0A606A31A;
	Thu, 10 Dec 2026 14:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lMGHkNt3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79AF1F00936;
	Thu, 10 Dec 2026 14:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914166;
	bh=woI/0ZsKm2gXoTXxvz0bBhsgCltfjFLx2HiQXGFLKW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lMGHkNt3CBbZkBj/BewlzcY1aCFn9+kYQA9wxK29oy8fbEmLxn7m85wt/9GOWk3CO
	 UUHLnZnF5oIXDBr2m6KGRDRwML9KiIxkYa1I5IIVvbKxXgnAVRHl8DeQmskdMElsXm
	 uScYKQg1+is2ksY/rNixjcR5FMhNqDpAGT1FJhtQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ozan=20A=C4=9Fdepe=20 ?= <agdepeozan@gmail.com>,
	Serge Hallyn <serge@hallyn.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.12 170/592] user: dont let a chrooted task join a user namespace
Date: Thu, 10 Dec 2026 14:34:01 +0100
Message-ID: <20261210134036.799153778@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1353,6 +1353,15 @@ static int userns_install(struct nsset *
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
 


