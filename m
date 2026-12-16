Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438633;
	b=NlF4gcGPHuNYbXngW1a+/uv80FTrEhhydndxVT4foP/Ejy2V098KGQpGT4WycOKUvfei
	 vHGZgucpcKc/GnngiKaJcPsDy5pnanhnGhAAaeb8whvpuBVMPu8PefC7QR7QRbSHt4sh2
	 tV2whb1znRT46an7vYAOCd0FZEItU43PSIRKsVM8FIdN1K9COn0OO6NLgm8KTWOAkaQ4I
	 9D1xgMWa6ZR6NcuXhhucOIfziLtxzFs8XJ/fS0jmyrH+ZucjgnzNf6RrpjKh8ECMOFPis
	 lEh6qpXsau+tDCKXn5oOPiVY4rXL4T3fMj82Iq/Z1r9qnOyfDdjULynI5mjJ1BEkVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UwsBi50yaqvl19Fi7ubaTDLVvF2mRB21aieGejxBg8A=;
	b=rsvqA5Te/E0av71NUdR5hDKNkUEUzw8sCIH2twWttMQoU9Q3F2LoCMVMBSajOL3ndia1
	 htyfo1wbeJWX5/jkoZk3q74UhfMvxPb0EN7TKcpTnBriDalORJUl5eMNSJQrGsi/YQZgj
	 J1k52nNbBpaMdnfNwa3iPDS3PdVcpAUEly4aV3atWUtpJhxmtAVlQj0YzOAu0G+T+m583
	 gz3xlliwh7ZaSLQRf2qQ5zlG1XKYIg4U1vp7WKliPpuxdUU7G1E1MSbpQFZjCXYOZlTjd
	 j0iBQYxLPLU0xlnzmolQYeoYw+SG5DVTLIfc8gNQeH3Up0ka1aIgMJxjmHHPKVpKKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C9zVgiFA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A24606A320;
	Wed, 16 Dec 2026 16:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C9zVgiFA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 299EC1F00936;
	Wed, 16 Dec 2026 16:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438633;
	bh=UwsBi50yaqvl19Fi7ubaTDLVvF2mRB21aieGejxBg8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C9zVgiFAb36EiljRhthFFtAXDIGINonKUJmY1mAKpKNTNeLzqih6Yg8Eg9QFORNPS
	 GfhV2xha/PK9ut6fHrQaZCcsgIX6Qke360bi4+GqUpI8kWqbAT4VTkRaZeh4jSJrhq
	 26WwyLtCawY7WLL84ze6uAm7fF41z2960oZ8v2R4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 412/986] ipv6: raw: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:44:31 +0100
Message-ID: <20261216145339.026727986@linuxfoundation.org>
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
@@ -848,6 +848,11 @@ static int rawv6_sendmsg(struct sock *sk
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


