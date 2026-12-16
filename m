Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433873;
	b=O+d4riHmeQ6YnISWE2Yjkfyf8O834iM/vO+QrYcJWNU1GJtKSkKhlrvbmXsA0Zct22KO
	 MUkVDgXMFItiXvpT2zbrXB8xTDk3lr3IRRLsv9MsjrLEZhPQFZ5Pp/tYxhQDii5lqMgaU
	 UJJqQ+xUlF9UKrPmh6uMniJJdYmhZ6vWOwS3vCdcxPbF09spZJmHkT0k45TTAo9RWb0yV
	 3rpiGsxXapcoDpofZftK9Fy89uNr/nRh2FQDv5MeJxwevwQe43P329FfL2OSzSZ69FLIH
	 K5zLN/WhKtZd0otyuTkeqw0LU8qvhsO5g44caiA8+jbC+JWvpZ9mE2yHlS9PByxwhAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nh6+qC1kY//DWqcArk36GDNAfODsfyY2tGV7zt2Fr94=;
	b=L+Pqu/LAeI9lV+Z3GemKB+W/LoFJtlJbckgzXV/XYxytv9py+4pJL35HEsH91gRF8pxS
	 yNWnQiVLSHrlJz6RgfeZtjNuXE5OSWK0PNswwJ6OwCiHznO0KnEw9wxS6ZNSeN6fwfwbi
	 tkHlj7qZRcELVenSWDpUVWH6WInQ3F5Uw43u/WgnAi0z1ycRXdOWlPxEtVgFLmrtUfxLm
	 yT7S/jSjRH0Ir95MyN2wgYET55uMz1/ZMsydPL6rbsoCfpwf0jXu+JMMlA3n2+I1VKsth
	 5KYLlNlzIdv0uOBnMmEHzezRp58oHWOpIsM04OA6PUh+2nHK97L8rlKm8CZ+aWXhEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ogjObJUo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABDC606A31D;
	Wed, 16 Dec 2026 15:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ogjObJUo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985171F01562;
	Wed, 16 Dec 2026 15:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433873;
	bh=Nh6+qC1kY//DWqcArk36GDNAfODsfyY2tGV7zt2Fr94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ogjObJUoTTfNbFGySHwRZFFD9knUtHhtiMbPPSxRjEvZkNcbAHCZmEddNlMn58b4g
	 TZFhTAW8gl31IbZJ1ssysrR2y/m8qhxdXWYI5jVpzb3JujZI1dOBq8wqDIWY6cugyF
	 fAPYIyTNUF6G9pAAkyrnrH00ETo2fi9j6Bk+jznk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0351/1124] veth: wake a stopped peer txq beyond real_num_tx_queues
Date: Wed, 16 Dec 2026 15:41:32 +0100
Message-ID: <20261216145351.223183937@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Simon Schippers <simon.schippers@tu-dortmund.de>

[ Upstream commit 8a0b03058ff700deb74f4b38f5a254238bdf4e07 ]

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops"), only the peer's veth_poll() wakes a txq
that veth_xmit() stopped on a full ptr_ring. veth_poll() skips txqs at
or above the peer's real_num_tx_queues.

If the peer shrinks its TX channels while such a txq is stopped, nothing
wakes it. netif_set_real_num_tx_queues() keeps its state, so once the
channels are grown back, its first skb is requeued forever. With a single
root qdisc this blocks all transmission of the device.

Look the txq up below num_tx_queues instead. Waking a txq that is not in
use is harmless.

Reproduced in virtme-ng with a UDP flood from veth0 into veth1, which has
GRO, while switching veth0 between one and two TX channels: without this
patch veth0 stopped transmitting within 11 cycles in 3 of 3 runs, with
it veth0 kept transmitting through 30 cycles in 3 of 3 runs.

Fixes: 08f566e8f83b ("veth: fix OOB txq access in veth_poll() with asymmetric queue counts")
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://patch.msgid.link/20261113104648.225983-2-simon.schippers@tu-dortmund.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index e5ea979005d2a..5d49ee56a71d2 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -984,7 +984,7 @@ static int veth_poll(struct napi_struct *napi, int budget)
 
 	/* NAPI functions as RCU section */
 	peer_dev = rcu_dereference_check(priv->peer, rcu_read_lock_bh_held());
-	peer_txq = (peer_dev && queue_idx < peer_dev->real_num_tx_queues) ?
+	peer_txq = (peer_dev && queue_idx < peer_dev->num_tx_queues) ?
 		   netdev_get_tx_queue(peer_dev, queue_idx) : NULL;
 
 	xdp_set_return_frame_no_direct();
-- 
2.53.0



