Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444734;
	b=eARIQ2IipIixh8gNww5hle3mgTPRszqgi6/sO2r0zB1hAdOB0CSwPuNBK0U0BDcJgaHQ
	 CUIrIOjv0OoCC5kmQ6CP34COrseaY0VzxoiRdFa0E628iO2WwFMtpnhv/cXObW1cpSF0Z
	 wcXUCCwT0uOejEt0I50JYtNX8I2xv0zaCXZxwlEtBsGrIyz1UzgvvLVn8RM7kjFbNzHdD
	 S1KONjoNbom6VVJ/gt2t7mB0UXsvEf8aFc5WW48MeUcSVcyx/Kc/s15fYOlrI6dsnGolU
	 DFyb5eZzqbSjJDs42kKYWA6cAZyND5AxiqUgkRIKn552hUWT3GSqBNjwwA0Z4/ShgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GQQnPhSxoSKrKW4XCrTdtqOtmVBrObun1j74Yn5ekE=;
	b=R52aXGCShgrA+F1c7jANd6dCo0W2ovyVQ5KaEut3Djwcjt/CoQbtA2UtaA7dJvXTtUmv
	 E3CoWlupahh6VjGKhgPjMAqmrM+JQkto+DamiwSkjISOhpJ8fhJJPPKbe4tysmTAHx3nv
	 aIM9YWDq10YQRI+Bs8cUqzXmTjC28ORXig7EoZaH8+gapSGiltALhXnoEtcfGJn+G/bFU
	 F2ghHI/e7yehk2eo5wWSa8XIKtiFxI738MhXnq2DAAxFb66qGw8tO6vrxRSo3s5P22nrW
	 hqs0MgZ6/wQ1q9s6rEJxfbxYIkjokjbbLuGaKkRmKp5P8pF8BwsjPldVdvJIWdB94vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZLRxDmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647E6606A695;
	Wed, 16 Dec 2026 18:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AZLRxDmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69DA41F00936;
	Wed, 16 Dec 2026 18:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444733;
	bh=+GQQnPhSxoSKrKW4XCrTdtqOtmVBrObun1j74Yn5ekE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AZLRxDmARNuyZ++Pe5H6hws3AzTGJEMYG0e1zGKUoVhiwmfqeUoSqyM2F6UHc7dZB
	 /pOjxwS9LEeYojsk2YvMOJrZkq6gYdl8kwY9a+tHKEc4w9nCcMbihx1+vpETeovsbd
	 d+etrKhGxRFa3L2uYuU9xN6LLX4YznzFItNQcjMA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 213/540] tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK
Date: Wed, 16 Dec 2026 15:47:50 +0100
Message-ID: <20261216145252.076410731@linuxfoundation.org>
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

From: Kalpesh Solanki <skalpesh942@gmail.com>

[ Upstream commit 0a3778b93be43f80ac529a1305a521ac55207a95 ]

When an IFF_TUN device is registered as ARPHRD_NONE, mctp_register()
attaches an mctp_dev context to it. For ARPHRD_NONE and ARPHRD_LOOPBACK
devices, incoming packets in mctp_pkttype_receive() invoke __mctp_cb(skb),
which initializes cb->magic = 0x4d435450 and zeros cb->halen.

If a userspace process sets the link type of the TUN device to ARPHRD_MCTP
via ioctl(fd, TUNSETLINK, ARPHRD_MCTP) and transmits a frame carrying
protocol ETH_P_MCTP, mctp_pkttype_receive() evaluates dev->type ==
ARPHRD_MCTP and calls mctp_cb(skb). Because frames allocated in
tun_get_user() have a cleared skb->cb and were not constructed by an MCTP
hardware driver, mctp_cb() trips:

    WARN_ON(cb->magic != 0x4d435450);

On systems configured with panic_on_warn=1, an unprivileged user in a
user+net namespace can trigger a denial-of-service kernel panic.

MCTP communication over TUN interfaces is designed to use ARPHRD_NONE.
Setting ARPHRD_MCTP on TUN is invalid and has never functioned. Disallow
ARPHRD_MCTP in TUNSETLINK by returning -EINVAL.

Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap device from userspace")
Signed-off-by: Kalpesh Solanki <skalpesh942@gmail.com>
Link: https://patch.msgid.link/20261112131056.234801-1-skalpesh942@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index fff733443125f..cdb9842dc1ba6 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3294,7 +3294,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			ret = -EBUSY;
 		} else if ((unsigned short)arg == ARPHRD_IEEE802154 ||
 			   (unsigned short)arg == ARPHRD_IEEE802154_MONITOR ||
-			   (unsigned short)arg == ARPHRD_6LOWPAN) {
+			   (unsigned short)arg == ARPHRD_6LOWPAN ||
+			   (unsigned short)arg == ARPHRD_MCTP) {
 			ret = -EINVAL;
 		} else {
 			unsigned char addr_len = tun_get_addr_len(arg);
-- 
2.53.0



