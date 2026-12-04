Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386616;
	b=TcNyF28mKd4pVWGQNnsp9VMgpd2vGErVaoYpSIhx7xM3+/yJLA8J7EkCyTcbZiz/dmaH
	 HTc/RTUsyBTSXv2mUah4wahM8v8lMkdL4PoYsyLbf2Rn3TD/6UV8MrFjiZFB9mfRy9vu/
	 JABTsnnMto9EB3qU+SCdR5Lo8eS+wespDzl6VVeJiPjaV52CQXBxFpaWL12Lzt/WW0nEH
	 ips5e/mawnZ1QmWbg+rPCIMuCjUPO2bsgP7GHrWGSvT/ZdD0K2BrdXjO4RHbkEJtK5ksp
	 FQTRNEg2qX0mDgiy79mavyHlBQnhPS9mRrJl0e+Qc7QZB8VIuaOUEddX0k1rhh31rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bI9orA7HkXXf5VC1H08MI3jK4RDh99dx34HieTWVNwI=;
	b=Ecu5MZKi5oQcha5EqQT8okkU3xIo3fPa5lH1b54J3zan35urS1X/bMuH1KIiiOOj5EcU
	 qivS8nIvRsRQToZWdgjJfImBCbpd12ZUEO/AWHcMG9NfgxOsqJSg5Z4Y/vfioCNn8/4kH
	 iLltvMHgJYjFx6eehhl74kR/BZJ6mKx5i/vLNP83vRQaIweAEGauY0+1ayyduVY7co5zp
	 o7Brq2N2o9ytU5dChZR9uA99snlFJPRXt6WBBT3Uxj9S+7waQChJdOXua7C45IZOJ0ope
	 3+Kn5n5+gh+clIwUbNAMfto+9Pl/rypFgIiaHToRBngLM2KJ7tOJjO3V8mkh2WlUBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lOMVHjUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA77A606A322;
	Fri,  4 Dec 2026 12:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lOMVHjUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F1291F000C2;
	Fri,  4 Dec 2026 12:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386615;
	bh=bI9orA7HkXXf5VC1H08MI3jK4RDh99dx34HieTWVNwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lOMVHjUIWLiAxv0le6bGkptaL/z1NIlNKQv1hdn3IelekJdJL3TYRYmDKj5EE3a3O
	 hADvgFDQdFAEuoX7a2l4t4gw/JBd6LCPtrhAGH8mUzb5vviKKWwygv2ZF/0WXc7VKR
	 MFkZQkIWwypWED/3UuTKhCj8BMiQFVCd/0uYBRV4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1040/1167] ieee802154: require CAP_NET_ADMIN for SIOCSIFADDR
Date: Fri,  4 Dec 2026 19:07:47 +0900
Message-ID: <20261204100729.290786212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


