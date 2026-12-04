Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382413;
	b=jtJnZF8xm4cY54IN6j0GnfN5y6TdstGBkWtvdo2+VLvs4EYogxweiTS8mOFqg6Gv6E5U
	 ijLEKAUrEj+vOIFe5Gi5Do8qFqXMJiWMTz6qfkj6IZxcRM7CvLmpqluluqwGS8BHCAwUH
	 y5mlLxCeOuEkV2BnNcdqKP4lFUneJfrkB6NXzWfqnJgc3V3H7PehYWPNf8DRGrte8uQRt
	 9NCulbetFQowlAaODIKytzbXPuREyxtkuCWeH20YC8ksngmRBUFPwJr3W3RK5iKo/Ko1h
	 z2Dq3rrrwquMOpVsX8IdIJQk7Frw6MPVYCvJ/bE6g+V1kLT7xNiGqW7qSY/YaOwS8WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ADyU6ZXfn6fv1fmXq+X9veo2UG3mq7wJ3eHyCobm+A=;
	b=LPbRpj3G6N1+pJxXyqv1svlqhyhJhVXWGocaNbVza/MiawCyZLCAa4ceCbffp3GYeu++
	 msDweJkOyOXqXuZtGveMJBrNgXpE4N2bMY3ST0ZptGHwenr3h6+4paiScAqhT+Ix2AxBz
	 Ri9e28fHe058Nj0pmj0Fz6AXgX5b1RgZj/WRxLONfJJGHvH8UhVhTN14juBzHXakP989F
	 nMMClRTHcLgyG4vXl2RYy3G2SDWcFE5TDQdS833hZBLUtmQwAgAV22Vu5Vn832fxQ4Vud
	 EqB2AhWabJstxA2R92eWVTTP3CTc+hq0JD0n/7uG29VX7rDZ3X0HI/enAZjQxDdtyug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rawu7eGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56834606A336;
	Fri,  4 Dec 2026 11:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rawu7eGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50B41F00935;
	Fri,  4 Dec 2026 11:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382413;
	bh=5ADyU6ZXfn6fv1fmXq+X9veo2UG3mq7wJ3eHyCobm+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rawu7eGh13eL2XqcSiemgyJs1E693DSwXg8eGn/BY+LKS6gmy/XoHy5Cvl2oE8rFo
	 2fPLRD2F/PXNeoRnk36ZUGx3zTvjQH0nqtbc0vCXG31iWMecKF0L/P4Vweg1Kc2D1C
	 ZZdKYawl+3MjhnfKFUXIz7S1Dm9h9EMWnr/zAJ80=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 442/703] ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR
Date: Fri,  4 Dec 2026 19:05:41 +0900
Message-ID: <20261204100639.564995803@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Sung Byeongchan <tjdqudcks0424@naver.com>

commit a0abc1e4c9d5b8b846abe4293b7bca578736da8a upstream.

PF_IEEE802154 DGRAM sockets are available to ordinary init-net processes.
Their family-specific SIOCSIFADDR path calls the netdev ioctl directly and
does not pass through the generic network-device setter capability check.
An unprivileged process can therefore change the PAN ID and short address
of a separately administrator-owned down WPAN interface.

In a local fakelb fixture, uid 1000 changed both identifiers and the values
remained active through a later administrator interface open in three of
three fresh KASAN boots.

Require CAP_NET_ADMIN in the socket network namespace before processing
SIOCSIFADDR. Keep SIOCGIFADDR and all existing state and value checks
unchanged.

The fixed kernel rejected the same unprivileged request with -EPERM and
preserved the administrator identity in three of three matched boots.
Administrator SET, running-device, invalid-value, wrong-device, cleanup,
later-open and recovery controls passed in all baseline and fixed runs.

The demonstrated impact is local cross-principal WPAN identity and policy
modification after privileged device setup. Memory corruption, disclosure,
RCE and LPE were not demonstrated.

Fixes: 9ec767160357 ("net: add IEEE 802.15.4 socket family implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Sung Byeongchan <tjdqudcks0424@naver.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261107093601.619363-1-tjdqudcks0424@naver.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ieee802154/socket.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/net/ieee802154/socket.c
+++ b/net/ieee802154/socket.c
@@ -128,6 +128,10 @@ static int ieee802154_dev_ioctl(struct s
 	int ret = -ENOIOCTLCMD;
 	struct net_device *dev;
 
+	if (cmd == SIOCSIFADDR &&
+	    !ns_capable(sock_net(sk)->user_ns, CAP_NET_ADMIN))
+		return -EPERM;
+
 	if (get_user_ifreq(&ifr, NULL, arg))
 		return -EFAULT;
 


