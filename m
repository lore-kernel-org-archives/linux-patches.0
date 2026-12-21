Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869252;
	b=f8XymaGE8lXuHU7fDXqDM7aVSnAi1FpDLZW/RIRjdwpOYzoPh/VAixn/UrAGR9ERxN94
	 ToCuQc+1cf6dRJtpPmmhsQAyzdx3DWQPfaNvLBnyPzNsFWuN/uHKM2uPzFjlXh/nkxXS6
	 yr3eZOaA21HDHcO/NwgkJhP7byTWABmonUtp06U/umA38nBy0Hy0V7uDKJvHDxLp/9mCY
	 WeA5CcKJsgFW7LE/WLnnKBd455kxmuRjrMlpq4wePbNPhklbAkdLsvvfpCgOANXTNm3bC
	 oMWIMBgaVJQeOlQ5aPr8dehU5i1e9GD14bBk//yGf0J2mu19VBKCXfK+SWYPQ56OUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0a1ch62VIhMHrZ6NNMPzKA/XH8efWVEIzjkYveTYSaY=;
	b=WFAN2M70hlSwYN4etAWGeWSkGL/t9yd4fGspoB29087oH7QLJMgtj7YQbKMoUan38N5Z
	 eMvp4Ys4+VDrmt1jqTNuBUWg/ZVTZXRadZXWDwDv4EX1y38REwvHHQALYUbCv1OGTkn7R
	 P9MoC4HPefdJ9tzFW1UKdl1kFc24y32dnGuYkvH9USSjw9pVvkahl0Y/R1eBMl7tHDWsI
	 ehXgydDLZ4+64EpQF1o5qNS0IK2rq7UF0ivsgrCGr0j4z3fTVrf/FQJ8zOAFcPZ8gOb1/
	 JxeHWYqJliGMVs4wkZaGQx88BJ+/zfDiOqOfY4KzPCnx3AD8SglE7yca1pdgpscijxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liLgLHjp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DA7606A31A;
	Mon, 21 Dec 2026 16:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liLgLHjp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CF11F000D9;
	Mon, 21 Dec 2026 16:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869252;
	bh=0a1ch62VIhMHrZ6NNMPzKA/XH8efWVEIzjkYveTYSaY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=liLgLHjp2IV4O7polX+v4Y1dNo9xsJLSxvIZc5YEnBnz0oHJoJxkaRH3DIhyMPYIY
	 VKAc02/ve5QvdU0rEjMUDxrxz4gUqWIpHkALNbRJyODGEvLt3zj7YwXeSX3MpwuJ5r
	 /hLFYdxdRsQ5bsMwNmURJ5tQnVdrIJDztA1OgkTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Burton <jamesburton@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 315/359] tun: disallow CAIF and InfiniBand link types in TUNSETLINK
Date: Mon, 21 Dec 2026 16:53:35 +0100
Message-ID: <20261221155113.349863366@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: James Burton <jamesburton@meta.com>

[ Upstream commit f6e87caf0e30920d7397d6ce5792629e8cf3684b ]

TUNSETLINK accepts link types whose consumers assume the device was
initialized by the corresponding driver. An unprivileged user namespace can
instead give a TUN device one of those types.

Relabeling a TUN device as CAIF made the CAIF notifier overwrite TUN
private state and led to an oops in tun_device_event on Ubuntu 22.04.
Relabeling one as InfiniBand let IPoIB child creation cast the TUN parent
private area and caused a NULL dereference in ipoib_new_child_link on
AlmaLinux 9.

TUN devices cannot implement either type. Extend the existing TUNSETLINK
deny list, matching checks for other types whose consumers trust
driver-specific state.

Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap device from userspace")
Signed-off-by: James Burton <jamesburton@meta.com>
Link: https://patch.msgid.link/20261210013223.3467998-2-jamesburton@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index cd0438a2695b0..908740340ab60 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3422,7 +3422,9 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 		} else if ((unsigned short)arg == ARPHRD_IEEE802154 ||
 			   (unsigned short)arg == ARPHRD_IEEE802154_MONITOR ||
 			   (unsigned short)arg == ARPHRD_6LOWPAN ||
-			   (unsigned short)arg == ARPHRD_MCTP) {
+			   (unsigned short)arg == ARPHRD_MCTP ||
+			   (unsigned short)arg == ARPHRD_CAIF ||
+			   (unsigned short)arg == ARPHRD_INFINIBAND) {
 			ret = -EINVAL;
 		} else {
 			unsigned char addr_len = tun_get_addr_len(arg);
-- 
2.53.0



