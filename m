Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438644;
	b=iK223YHK9rBE5EkVMwOUVWSIFMCjjR4BybcvF/hUt7wn1+yIKgPpi+UodB19y5katejW
	 YpjiVNQIAOwAeWafw7n2txMzif6slKx+LdPXnkCzlzjXra6OHVTFboSFS74/SUfbdmD/9
	 tU9zxGlONRUr5fs9H3iksKEPVcamz2cZO36SqKINGig+BbETDPwn93s1PQ+BbYyJZ270o
	 4i9/PT/mkD4Ch/ButJBIeB5zaT7AzV9d2Qjix8x++MGam22jcHpuLPLPnuX4rd0y1eQYv
	 +Gm/sOPToLIK8QdZgve9RMWKuBBGsja53P5r3JTbC4BCmlLPujqDQQha5FdtvWWM/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G8DQOdvVzfX9TVzlDJMD4qXCBcaJtVzh2x36nC9s4zI=;
	b=CiwKg2RGAGZN2LeJe7lf9AGvRIaIJAJ/zhScLAmNcauyybkK+IAXlJqFwkQwNK5x5oar
	 v/Awsq7KNgKLVo4cp8RKV7PjqTl5QqHUsfGNGgWxbV91wb+/oDxiKxOzknSBiTSqpIQ5V
	 fIuO0s4cODhzy++UJD4+EswsjR07G0SukwYwZy3jhWE0AlKa3hZI8vpkAtUI49e9cumlT
	 z6c3RswCbscMAX7jyy3G+QN9/PGTKjeuUb7IDIet1onWfBl3Afbf2Drp2iGqVDbHMM64q
	 X9OQbu+hNdu8FKZ1V5nlebh+OLSJJHCTesqHTKB5LVIqyVey7TdO1sugpX30DxcffAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yg9KFX0D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2508606A320;
	Wed, 16 Dec 2026 16:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yg9KFX0D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F36E1F01562;
	Wed, 16 Dec 2026 16:30:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438644;
	bh=G8DQOdvVzfX9TVzlDJMD4qXCBcaJtVzh2x36nC9s4zI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yg9KFX0D3Qfz4Aq1oMlmmF3c5VjdPZqfN3Sk/6k2q+qxELcQ0vSkko+A7P8ZUhqJC
	 AkHYuNn3RwmI7OrvwHnplnj26TRQCveuD2tPtTHiNHD4he/+binqupviCzmFAvMPyf
	 PXUHioCVfwBD4MKK6J59EfTz0WViWST0WqLZHRAA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 416/986] l2tp: revalidate IPv6 flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:44:35 +0100
Message-ID: <20261216145339.117577697@linuxfoundation.org>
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
@@ -599,6 +599,11 @@ static int l2tp_ip6_sendmsg(struct sock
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


