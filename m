Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439365;
	b=jZ7mbVAKg9I0EXYnMIoPehzUjyP9RV9h1iLhK9MAZ/YBK6kkaYrNKSCeBC/cCk4x1ZN3
	 yMB0nlvJUZ6dVn5CSxhwe/Bx1olPLBkm4bDHned6kMwQIcdDvWMSyU+g0Mc4c7+L2D96Z
	 tTUoSf8B764AT4cwRpOgW73SAe3EIZt1RU9fQOHSyORh/QupUBiN/ajUqwcaskAJnUqs/
	 hz9RYsV9g+fzUhKLaLdoRhwnBGvUaJjAYx4T4fQOuog+Fy1ewMxRFdQBp32OVNRD0PXM4
	 gPpLbEDk0lrCVCjISGQDEwSPnf3s2tMcpy3TUZEajmjhrJiXs9MaAflvICe4AR53dOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8com0iS9J0urg5nRtU54HQ+w2Y+CfJWVxVDE9JJcsUM=;
	b=CKtv9wnMCdYVY9B63llH/4pDSxeqJF0T1utoK4sYQNcnwjD7jMCijc/L6iSCi/+8gVCu
	 GUzflQGwjjXSir3qQD2l0uaJB2ATYvEUay0ycFqcQOqlZm7rEF0HNBExcC23w1ZsTqb1Z
	 0PfaPQshj3rYyXFM8BbGWe/9crx+vGYrJ27YAHnb4Z8v0lKt3qBIQTGLQXEMdxBJLjG3d
	 naz6Fy6eJjbh6V9/KLJ81BICF8pYbpQj/i4KF+77vvCyhN3XgP8AYiLO6YDXmPjmt3y0X
	 zxkZ4iZK27aE0CkO9noyHH78lSaAuldLQe7z1CjJVtvFkyVfAPNnOYiGgNWUjFuyvvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Kyh/tlpc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210D6606A321;
	Wed, 16 Dec 2026 16:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kyh/tlpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7365F1F00936;
	Wed, 16 Dec 2026 16:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439365;
	bh=8com0iS9J0urg5nRtU54HQ+w2Y+CfJWVxVDE9JJcsUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kyh/tlpc56aM4xD6uMGwB3K53g/egS7pV6GLY3SYuZzF8+nKDXDv9QDpDXxXn5t3J
	 ahEgL+cPLeeW9rB/YmrU75I4g1G1UDeftjMPM5s1P93AVVgXIVQO3a3LVHX2UWqPzX
	 aSuRx/e5KXNNVtwUtUwJDa81N9TOLuOCyB2nw3W4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 670/986] devlink: fix bus name copy size in notify filter set
Date: Wed, 16 Dec 2026 15:48:49 +0100
Message-ID: <20261216145344.964944487@linuxfoundation.org>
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

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

commit 4f9ee510c55e7a476625963816dcf114abfe3d29 upstream.

devlink_nl_notify_filter_set_doit() stores the bus name and the device
name in one buffer of data_size bytes, the sum of both attribute lengths
plus their terminators. The bus name is copied with nla_strscpy() using
the whole data_size as the destination size, and the return value plus
one is added to data_offset without checking it.

The policy does not limit the length of either string, so the sum can
exceed U16_MAX. nla_strscpy() then triggers WARN_ON_ONCE() and returns
-E2BIG without copying. Adding -E2BIG + 1 to data_offset, a size_t,
makes pos point 6 bytes before flt->data, inside the filter header. The
device name copy fails the same way and flt->dev_name is set to the bad
pos. The command still returns 0 and attaches the broken filter. It
does not require any capability, so an unprivileged user can trigger:

  WARNING: lib/nlattr.c:779 at nla_strscpy
  Call Trace:
  devlink_nl_notify_filter_set_doit

Pass the size of the bus name's own part of the buffer to nla_strscpy()
and advance by that size. Each copy is now bounded by one attribute
length plus one, which never exceeds U16_MAX, so nla_strscpy() cannot
fail.

Found by an automated code-checking tool. The warning was reproduced
in QEMU with an unmodified kernel by sending the command with two 40000
byte names as an unprivileged user. With the fix the same request
returns 0 without a warning or KASAN report, and filtering of netdevsim
notifications by bus and device name works as before.

Fixes: 13b127d25784 ("devlink: add a command to set notification filter and use it for multicasts")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Link: https://patch.msgid.link/20261201-kbug-l1233-v1-1-e42766f6d4d9@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/devlink/netlink.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/net/devlink/netlink.c
+++ b/net/devlink/netlink.c
@@ -61,9 +61,8 @@ int devlink_nl_notify_filter_set_doit(st
 
 	pos = (char *) flt->data;
 	if (attrs[DEVLINK_ATTR_BUS_NAME]) {
-		data_offset += nla_strscpy(pos,
-					   attrs[DEVLINK_ATTR_BUS_NAME],
-					   data_size) + 1;
+		data_offset = nla_len(attrs[DEVLINK_ATTR_BUS_NAME]) + 1;
+		nla_strscpy(pos, attrs[DEVLINK_ATTR_BUS_NAME], data_offset);
 		flt->bus_name = pos;
 		pos += data_offset;
 	}


