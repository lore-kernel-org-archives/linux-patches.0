Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441949;
	b=ZrChWd2VDnV7T3YKpTWkneoU+vwBNAa67EH0IGiiM5ph4tR6Ye+5DLH6S00K1PljVmJS
	 fivY2Y5kmAqXhiuxUD5YNQ320IPg1f78dwL4CUFEx/LEna8zVNBDipBzYTzxnVWXJy+eb
	 xd8qg8TtWbw3JMiEY7kH6cYsIfYfAQcT5TfmS987lC7DV1OjlIyxl3XWolcAtIF02owCT
	 ETIgy6EFXNJFXImG0kPKRjxaHpHc3M+r59MVoE+hNpYt5jytM26Ffa8IkqfhI59cUiruR
	 uMOaRqf5Mm/KA2cHHoASK4pVsx8ICZ8FbC71EDrOnmwoJKdbbCiLLi5RwrL3Sohn+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uddfEgWAWvkBTU7qWZ3QAeL0J+nSzsB/0DlPhdmKsGo=;
	b=b2LZa50zXRZhKKf9UZZ5ndXllE4K5j2pfYeDQqPf/P6anrINa2CDwQFhzhtx6NWfyHrZ
	 W4pX1leTF9Puid57LaAPc3c2ZRBKStRZstdSGQ8gSQ9abRjv01xlejY6tbYKfvZlRWWob
	 cK6EKVT9iTyvPVJpfCVbtJex+SOatEtl3nbdqInpvthzqN/wm355snpCcMralRUgEjmYb
	 FMSrK19qvtCPDbhBq9cgQR2L6KfqxTUmo1VLEdWT7ph2vMwTu0lnTiFEW1RoE/hF3TbXw
	 iHhjbbsU6z9/tFE0HiZoMk2by/UUlDXLJRF9FUaGcOCgP+5TBXlyBRmZqK9StSWEY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q+Id6yiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8902606A31D;
	Wed, 16 Dec 2026 17:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q+Id6yiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0AC1F01562;
	Wed, 16 Dec 2026 17:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441948;
	bh=uddfEgWAWvkBTU7qWZ3QAeL0J+nSzsB/0DlPhdmKsGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q+Id6yiS58utvWXyALRahjqdg0DjDwjSoaX3b99Le1VJ2YFwA88AbjWopSjhArNIG
	 ptFf6C/vn4oLyXcfdKy19NbODBHhCbHDIrebj8s41N4S5+SeumuWIfVqxgFBgQlplV
	 tw0gCGFXX363OkuXIEcQ5w67Z8JQMmc6rHj2NIyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 589/747] devlink: fix bus name copy size in notify filter set
Date: Wed, 16 Dec 2026 15:50:59 +0100
Message-ID: <20261216145321.531978294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


