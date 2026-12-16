Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443202;
	b=AycYYvLLA2O6Ip/BdGx1ZfnPFeA7Hf1KiKCRFGhBFlbN0cS++kQ5G7GxPNpUDvEZGS4o
	 uPCfOg6QAOq/y0dTOK6FVBs22pGSIXgdJmD6onI0bkyedib8BWsXW40XNmiYksbQW+jm4
	 f1yDHQ6y+h4RuZQdjnxPXbSjSR4nU7EjabWcSj+nz9v6Di+vzEfBK8eSO8kFTbeqzB4pb
	 IOzwyHlaRnHzKQjR5kUch18N1RHKZAqwcSj7cT9IPFQsutOvj3F13cITMvUgaT/Gjt+uB
	 wdTTwOaaONLhH/k9aejv/348QhfP4V891ZG+YyoTtDjzu1BNC0FRE8ufxtHJ7U4D8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jblkTJaid+w2llFZXQW79G5acYKcK2/5Fp8LdvS5jWY=;
	b=cp2jx/4qZhvHkzWssBVPv5tdKpKqWmqpvwv7xUiwu2yjrewFsJlTZicrbAXVM+yjgFEf
	 uJihHJDOmxTRNc5ryopNxxs8FlOrrZvfFPHs54/6bafQ20cuf0eS+TJQEjgfPL7qLD+mN
	 w189DCfTr9DLsP4keiTx5eyJ5k9fsdMAaFBkB6M9GBbKxh3X1KIg9uFkwN0BYRKHrVIfS
	 XYCCGB07zoYuKkOA0ia2S8DOBqP8JLEjLqnIycKUgBcbge5DEWuh10JxRoskhBS+oS9rW
	 4/iWA+AnkVoJ15sNLdwhwXQmzRbiuWxehwr/m7DSS/QEeDFvME/XnPiKJ3Hy74ACxRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUJxhnvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AC6606A31D;
	Wed, 16 Dec 2026 17:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUJxhnvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22F51F01562;
	Wed, 16 Dec 2026 17:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443202;
	bh=jblkTJaid+w2llFZXQW79G5acYKcK2/5Fp8LdvS5jWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUJxhnvULOEPo1L/mBOExf9IAc70+rsgdaxmviMY2OK8/TlYeGOmo9fAWzYuxH2BF
	 NwID3t3GBKBoLeYdGOpsFn/MFGS4Eq2s4Z2P3z36ENHam445hyc1qZfmSiQHFgM3Dx
	 LVDLrPi7Na8ppGWJraArQIy+RmiBJuB0MVRzgTbw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 302/631] l2tp: revalidate IPv6 flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:47:58 +0100
Message-ID: <20261216145302.087671320@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Ruide Cao <caoruide123@gmail.com>

commit 83adde8bf05c2a20e149ea22cb24a385d9b107aa upstream.

l2tp_ip6_sendmsg() looks up the flowlabel named by
sockaddr_l2tpip6.l2tp_flowinfo before parsing ancillary data. An
IPV6_FLOWINFO cmsg can then replace fl6.flowlabel, but the ownership
lookup after ip6_datagram_send_ctl() is skipped when a flowlabel
reference is already held. A socket can therefore name a label it owns
in the sockaddr, override it with another socket's exclusive label in
the cmsg, and transmit the exclusive label, while fl6_merge_options()
still uses the options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: a32e0eec7042 ("l2tp: introduce L2TPv3 IP encapsulation support for IPv6")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/01d770713a6fd42467f0d955a556149632bb9c4e.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/l2tp/l2tp_ip6.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/l2tp/l2tp_ip6.c
+++ b/net/l2tp/l2tp_ip6.c
@@ -570,6 +570,11 @@ static int l2tp_ip6_sendmsg(struct sock
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel & IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))


