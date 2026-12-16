Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443194;
	b=2GC9frE5Nz98FBMtNRPvVS6Sk1DtLBoZg0s3PXw3lMO8Cu/EwqPiavu2qI5PZ5On7nhy
	 vbXyRQhfPhNhLfj0Z0UICuZZBw+AZoBkcpGOOqqKFuG1LfAgNHy0YSij1iSEMJpi9GyjW
	 j22kSM9lYkMcmxvYdynrzJH5jm3TXy42VlnjhK4SH5FVcz7Q2XF8dGokEKCqiPzkxprZN
	 MWM1ibZxRDsiuy2OauGVMgLLw9snJgj4qo2ihREmEmreb/RDPfb2jkx5PBo0MYOmItbFX
	 Yor0jpgHM9zjQ7cwpdXph5R4D5H6+jCk5HO+Fk6EpURJjJim6xkBf+NRlHFjDXgZO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zryoKAPsS1MPQm3twOfp/0KX2WIHrbsdfLxVMZwkHOU=;
	b=RQA5MsE3Z+hTEFswxcEseA/l7SZwMPoojOSJqaHO4DKX08rQPBhtKeUZ3ro33bELN5Yp
	 ejo3r8utvMLP9qBIUD24wGsfqYv6P7x2AT4OGyptosDVpbHbDLUkFAmfF4Q9qpU1pjFyw
	 C2AMl90vvTNWR03McEzk9GOFekqtKsyZpx6X3GhYzOLolIgIgEeg5qmuR/qvMnSi6F5Sp
	 68oPUglxz2CPt9sgUBmRK7fMBTw2zYyaShkpeE096HzOHnM094aP+A+V/ce2fKfLVE3eE
	 G5DpSwrb92P3AAmlL7fZ53+a3WGyUNUYelTiSCmgqdl4jj0Q/+QWu0UmSHCkRVy7ZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3BtaOar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B26606A321;
	Wed, 16 Dec 2026 17:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3BtaOar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5111F01562;
	Wed, 16 Dec 2026 17:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443194;
	bh=zryoKAPsS1MPQm3twOfp/0KX2WIHrbsdfLxVMZwkHOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3BtaOarzTEfpudYWpbH2ryQqCPd/NMe5oVIyeqZ6IrDMXpynP5m/VlS8LypIje8b
	 WLDXRlQMHaD6kdlQZ2jeoBWo8dHLowesbWFFyevjkpUiqan08uPcsLozrILNpXH7/P
	 ifd22sDA9ojWS+/Q+gAOm4CiM5jqz4G7DZzJMMVg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 299/631] ipv6: udp: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:47:55 +0100
Message-ID: <20261216145302.017202741@linuxfoundation.org>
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

commit 3a2fdc77a6885bc602d4664b327e8f07aa7ff88a upstream.

udpv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6->flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. An unprivileged
UDP socket can therefore name a label it owns in sin6_flowinfo,
override it with another socket's exclusive label in the cmsg, and
transmit the exclusive label, while fl6_merge_options() still uses the
options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission. A cmsg
that keeps the same label, or a connected socket's default label
overridden by an owned label, behaves as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/9aaca54ab8555a48300d2847a02520694fd4bcbc.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/udp.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1563,6 +1563,11 @@ do_udp_sendmsg:
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
 			if (IS_ERR(flowlabel))


