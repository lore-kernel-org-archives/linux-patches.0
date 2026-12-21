Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868643;
	b=wIvwjJNxbGQUJt+iTp/yc+hy4eC1dm6BvrU7gJrCXhLQJtAdsF36MXdbF8lqmZ5mFUxk
	 OaB7tdXXDzfKK89+PhVlZKGjxDyPkkD/pmakzx4p7JJE1e+5sdtVjZgtrKyXA65A3GSAv
	 bUjwXI8OUpJBwg9/XYhBIXZphFTb7dKyiXUGFjRxIvK0Ak2NLM3TF8MaU6buloOW7KvqQ
	 FfwzFLhmQ/ti580WH+eVNzDY+YBI9v0G7aU50+omamlmpVVhMfywcL/tuJDwKJl4ZdqHf
	 yPpOnCiAt0ezOCWoRMfVo8693cOH0bLbRfYx9curELCG3BuHwIRv5wfjqfyVNkf+KTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8wx5++5C7koD/liAWGxjZ9zVk2xjvYVNxED7u54GPZk=;
	b=LX6Biv+aIVCJG/+If+gQtjquGAg1iQHbMbJUv+FW68q+Q8/6125anJvbBTPKThJANZLU
	 vH39lUQ9ZfioZQEf5ZizFezbnMPJnAGjcliaAaL4Bp4lbUyIFvagA33EE3Q17y6n3Li11
	 iMTB0rLRw+qvh5M4j5naeMN5y+JyNAviqNhh7LjKoScTnPIF8jRYClehuuskJmmIbWb1s
	 DJXixbJ8rcRCV1hvnhuktBArKDdSG7u5MyyUKUptjRsFzk0KLTy6djdBmIta/goCIZIPG
	 4ORyJqAyMBfFR+Mc0gYsJUidVVLe9Y3UInHUIeFYAooD4IcSsxtOx1sH7k+0pTnuFhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TdoaHSOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9B8606A31A;
	Mon, 21 Dec 2026 15:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TdoaHSOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4491F000D9;
	Mon, 21 Dec 2026 15:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868643;
	bh=8wx5++5C7koD/liAWGxjZ9zVk2xjvYVNxED7u54GPZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdoaHSOdRjzOkU6QR8t1qzpyULFoJaGiC3IbjSmYQ4ds+Z7iair+ywsRZeD4YvCtu
	 wD3WEKjNpDMfLqyFiV8+U1CIWGMMGTiOYYHT0JUMQLBKiq3DSbAXkvarUL8wDr3aY/
	 SJrT2nCroM409Nr1zYg7+h+4wM+3roJKv9AYNYI8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xun Ng <tianxun.ng@bytedance.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>
Subject: [PATCH 7.3 034/359] idpf: ignore link events once removal has started
Date: Mon, 21 Dec 2026 16:48:54 +0100
Message-ID: <20261221155106.806481938@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Tian Xun Ng <tianxun.ng@bytedance.com>

commit 4ab1095faaae0f63334423b8044727c6ac5808d7 upstream.

mbx_task keeps handling mailbox events while idpf_deinit_task() releases
the vports: it requeues itself, or is queued from the mailbox interrupt,
until idpf_vc_core_deinit() cancels it once the vports are gone. A
VIRTCHNL2_EVENT_LINK_CHANGE event handled in that window looks its vport
up in adapter->vports[] without a lock, and idpf_vport_dealloc()
releases the netdev and frees the vport before it clears that slot, so
idpf_handle_event_link() can follow a NULL netdev pointer or use the
freed vport.

Make idpf_handle_event_link() return once IDPF_REMOVE_IN_PROG is set.
The previous patch waits for a running mbx_task after the bit is set and
before anything is released, so on remove a link event is either handled
before the vports are torn down or ignored. Shutdown has the same window
today; the last patch of this series sets the bit there as well. The
window also remains on a hard reset, which tears the vports down without
setting the bit; that path is not changed here.

Fixes: 02cbfba1add5 ("idpf: add ethtool callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xun Ng <tianxun.ng@bytedance.com>
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -40,6 +40,10 @@ static void idpf_handle_event_link(struc
 	struct idpf_netdev_priv *np;
 	struct idpf_vport *vport;
 
+	/* The vports are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
 	vport = idpf_vid_to_vport(adapter, le32_to_cpu(v2e->vport_id));
 	if (!vport) {
 		dev_err_ratelimited(&adapter->pdev->dev, "Failed to find vport_id %d for link event\n",


