Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443199;
	b=WU1gMeafmz2Qzn9AT/BcYgPbhbUOl1disIfcq/v3/eUdr44ol5zmBkvhAbQZ6cHaXI8P
	 qGLhyvzITYETg48zrZlcIfLCt50IGXXkgb35UyH01WMRU5rWuyQiYKPy6Xn+7euZ/QJ2B
	 CP9SalA6dihvJ2tbpIezAYwEHCBLFIrHzWtRgVAN3OPp/oTLY990jZ/qZutqFoYgjiP9f
	 tAyVC34/1CpIIwx4qCzZR6t2VRZyCk0pk7YFPGr6ZqVcqzCTqgKUOkYxBYKdOxa5eji2s
	 1N/SrUJbbhPGq3dJikukUqwBbJ91+LoqwW+rnBD6URFIyHJ491wgGgml1mx+6BYa6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bdv6icNLrhQ3J62OvWGIXRq/9FZzZsr/+2ENJ9XpamQ=;
	b=ttHH11LnNwHg2I8FiQL5Xjr2WhtYSFpTkozadxUIibPG46Nbd1DU9J25Df7ohCynjRt7
	 hwaYj9kjO8yQr1A7zfESYRjGrXut9VP2dxhJoszxKIYPTgCqykEOjcoWdrCl6VdGYpDzh
	 AUfGJCmm+q36a0mfmqcbcoeVaYZ1ZbL58ATAkdw27ii0x/hzI4yhX9cSdp+XxuQCTJOA6
	 OSgajhiuO0KMZnE5z2pdHdvO/ULfcFkDy6kZkGpk1lho9/ZCXSRfRiL/hLxg2E0EerXMc
	 Vvq3MofXqiV6+uYcntVBEQdwx8hTAJAHcOAhjWlNbc7UZmWws1sk5nBvqVzJZuhz9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKez2huT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAA5606A31D;
	Wed, 16 Dec 2026 17:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKez2huT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2022F1F01562;
	Wed, 16 Dec 2026 17:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443199;
	bh=bdv6icNLrhQ3J62OvWGIXRq/9FZzZsr/+2ENJ9XpamQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKez2huTsW4qSNmcbuP1g6oTV7R9ube/QbDpmVtbM5S3h+M2CnJ4aC3NHAIgM3+Af
	 ewQ1jaFUxFmGsDc/0NtY1dZGoryKbURdECytHnTD1ce9oTRGeDIbRi2GD7ghSSO1yI
	 +Q1cRyDMkFG7VxOzvZlJCwvHl+ZXhhAaM6wwQFm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 301/631] ipv6: raw: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:47:57 +0100
Message-ID: <20261216145302.063989916@linuxfoundation.org>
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

commit 0240cf9464ce6afaa5dcf661e17c113bd05b4860 upstream.

rawv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6.flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. A raw socket can
therefore name a label it owns in sin6_flowinfo, override it with
another socket's exclusive label in the cmsg, and transmit the
exclusive label, while fl6_merge_options() still uses the options of
the stale label. Creating the raw socket requires CAP_NET_RAW, which an
unprivileged user can obtain in its own user and network namespace.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/c91c0e8850d0befbd088e68165e52c83b39eb715.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/raw.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/raw.c
+++ b/net/ipv6/raw.c
@@ -842,6 +842,11 @@ static int rawv6_sendmsg(struct sock *sk
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6.flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6.flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6.flowlabel);
 			if (IS_ERR(flowlabel))


