Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870067;
	b=osVEuJDEMdBp0Jo+nAPatNjOabZFTHMOIDHqW8K54zj6NJShCopi+bGUSKXilktrGOXT
	 anlc6/1gE30BBHaH0vsf7tfHx43nPX17sc1fn9+jWdbJbl1lAtdjiGYHvqHNB//zvn33/
	 irmgpd5O2wPS3FupIVQv8Hl0S3MTQnDpPy3x2mB9hQKc6l/PnHw4NXnoeofm1UWYjCxxj
	 F6q4m53OcrQMb8+mF+scPglzAi1Me2c8sZGG8WqclKPLLRtmfDNIYy68iGEz93Ut5OV0f
	 m2p+U52JVx9NyKvl7FzNSxumnWGPOxtSBYSwSuAsEfs8MQWue/lXSjozhIZJPlst6mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6lo2vAi63K7Y5Pvb0gcJ8wArk9rHnKDkTrA+Qfatxxc=;
	b=EbtqIz86mo6PJtuH0P+dDw+2mO2FkCXJx671NfZCx/Vmyv75i5uuZxaXtDqb3ja2/xl0
	 tOSmJ+kvkTv+AQLdiowsJn/l2Q42L1+LVp8MNIoRiycmCnV7EWL0Ip01aWXhOtfrMtNPp
	 MDwaeX5eAXdR8kNg/7GZb6T78+VslvC+/Fipdlj7VtP7qW1r+Msl5LtsP9qa7S70LGuUf
	 xAM+bR7nyIkB5sy7skr14XBi5HPF9LgfcD030gKljXmAsz7fQmrSs8n9zdDu31MWM7Bjw
	 gIgGI5Pgn6uQfje5gWAAN0KqQhpjkCg1zu7zwUf7Rf0acMC9KG3N4PB79ZRG32i4uiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mu9KuDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AA8606A337;
	Mon, 21 Dec 2026 16:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mu9KuDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FF81F000DA;
	Mon, 21 Dec 2026 16:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870067;
	bh=6lo2vAi63K7Y5Pvb0gcJ8wArk9rHnKDkTrA+Qfatxxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0mu9KuDVDqjzl69KX5JQbgR2C9BaBnuzrTbzmOx/gAA1jvCRSuG2kxm3Pj7QzBH6U
	 xlATqGJ+L+5YSDH5oYtgTgYmxC76TbcqxOigSptPHDguveAVdwNLKJBtbOtGQZAAbW
	 IyH+cdAf6ZlpjvpP5tvfG2LDJIz9zefpd6x+cxgw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Burton <jamesburton@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 271/336] tun: disallow CAIF and InfiniBand link types in TUNSETLINK
Date: Mon, 21 Dec 2026 16:53:32 +0100
Message-ID: <20261221155109.678033480@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index d75d3ca12a810..15ea9f991a5fd 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3288,7 +3288,9 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



