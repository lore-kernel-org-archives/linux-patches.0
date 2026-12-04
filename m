Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379814;
	b=hEZcDBaYolLl9kLFEnDHz/bWKJmlqAZGnZ1koE7CP0LAgK2j6RLOW+bGAWZ27BTBGcrP
	 pK1YY1ioB5QQbj2MVPVeKhMQh/5DiQ3bAQeMYVogpzD4xaxFdXmzGBOfcMRc5wM/xrfBD
	 sLQLpDRAhYYhUXuf7N5NdPatl++ZhZVd2jxf3Pljy8IDswomju3evj8A/GArIQygJTyFZ
	 XjkcdhCEmyPGmGHYpBnXEvw6GkZl3tc+NoIN6pdaXxk7qH2CsnQ0GFJ/KkhGwBP2Nq9jz
	 fZCKXF4NPFxPiTM/bQ2YzUb80r65pXr3mBHoffLKIfQ0HAeITnD5Lvdf8f0dPIbgkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rw8uYKzdyzDLJEtcdAFc4lE64kjYOaf1tgExkdhcF5o=;
	b=nD/5+ONVTuuI8smec36S7hME20ikNYcUC82ww3Xdpyhintn1sOVNlnLZX5Kmc3S9R9Bg
	 KF/3I6f5dZy0cmJtwypT9jQncBP0TwCatvkRQdzNuhPcQSyoRY5eceC0/Du9r3TnKvYce
	 +lb+VVAfrnG2UHOJJpoLkntaYt9DMeDJrQ0MIaqcFg5j2ourd9qQbDf4k/gY0cXaoiKDo
	 FNnwpvgXZplKPsOpSzjhfPRdeGvK7COxLVxY/CyjXJsHPn3lBWamFOJ+5CiQGkeIdXqK4
	 2+EYpeIyPqmGwIFgwGCesy6XlBiv78gZ4Sz+2l5tt7WFBLWatxeeJ85NLxxeHfVV3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EriB5N9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FB8606A322;
	Fri,  4 Dec 2026 10:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EriB5N9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18E11F000CE;
	Fri,  4 Dec 2026 10:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379814;
	bh=rw8uYKzdyzDLJEtcdAFc4lE64kjYOaf1tgExkdhcF5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EriB5N9ng2cezOdjXwi27pjsX1HeV+sNgyqr63HIsgf/QmHmk8pkpzKYzSeQ3GPlF
	 OIETRuENqRfdRxjp+vIT36qTEbvpcZFL7JA07/wO5xafCJtQ2k1FTR1A/Ma+nG7l2r
	 nPJKLlfRqhpXXt6ArEt7kuPvXU+W0I8IKUXrVf5M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pin-yen Lin <treapking@google.com>,
	Joshua Washington <joshwash@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 046/555] gve: Block invalid ring sizes when device options are 0
Date: Fri,  4 Dec 2026 19:01:29 +0900
Message-ID: <20261204100607.832765492@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pin-yen Lin <treapking@google.com>

[ Upstream commit edc9a730ad3c98662047a76db2d7f26ea4350b2e ]

On older device versions, minimum ring sizes in the device option are
reported as 0. The driver imports these 0 values, allowing userspace
(`ethtool -G`) to request invalidly small ring sizes.

This issue was discovered and actually triggered by the
drivers/net/ring_reconfig.py selftest (ringparam test case). Halving the
ring size down to 1 triggered a kernel NULL pointer dereference in
gve_tx_alloc_rings_dqo():

  BUG: kernel NULL pointer dereference, address: 0000000000000002
  RIP: 0010:gve_tx_alloc_rings_dqo+0x1c4/0x510 [gve]
  Call Trace:
   <TASK>
   gve_queues_mem_alloc+0x29/0xa0 [gve]
   gve_adjust_config+0x1b/0x140 [gve]
   gve_set_ringparam+0x1f4/0x250 [gve]
   ethnl_set_rings+0x260/0x440
   ...

Fix this by falling back to the driver's default minimum ring sizes
(GVE_DEFAULT_MIN_RX_RING_SIZE and GVE_DEFAULT_MIN_TX_RING_SIZE) whenever
the device option reports minimum ring sizes as 0.
The device reports either both minimum ring sizes or neither, so a
single fallback for both is sufficient.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: ed4fb326947d ("gve: add support to read ring size ranges from the device")
Signed-off-by: Pin-yen Lin <treapking@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-4-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Backport adapts the field path to the flat priv->default_min_ring_size and uses option_length < sizeof(**dev_op_modify_ring) instead of == 8 to avoid reading truncated option fields. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_adminq.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_adminq.c b/drivers/net/ethernet/google/gve/gve_adminq.c
index 36acbcd8f62a4..579c66aae1c70 100644
--- a/drivers/net/ethernet/google/gve/gve_adminq.c
+++ b/drivers/net/ethernet/google/gve/gve_adminq.c
@@ -188,7 +188,9 @@ void gve_parse_device_option(struct gve_priv *priv,
 		*dev_op_modify_ring = (void *)(option + 1);
 
 		/* device has not provided min ring size */
-		if (option_length == GVE_DEVICE_OPTION_NO_MIN_RING_SIZE)
+		if (option_length < sizeof(**dev_op_modify_ring) ||
+		    be16_to_cpu((*dev_op_modify_ring)->min_rx_ring_size) == 0 ||
+		    be16_to_cpu((*dev_op_modify_ring)->min_tx_ring_size) == 0)
 			priv->default_min_ring_size = true;
 		break;
 	case GVE_DEV_OPT_ID_FLOW_STEERING:
-- 
2.53.0



