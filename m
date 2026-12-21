Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869556;
	b=AqYj410Wc0YVG1EIx5IxxY+S/VMcwhGCt0xpIWlrDCf1m+wFx6RTfa9YVLJ0/7sVVLs5
	 oHxFl3HvXXTukTHMUTjSxZvXVa8dPKGobooXEHoybvYpxAnC2vQ888ykYobNtltbHAiq2
	 Dztdnwfma9FC0Q1AQBsw8TDVRbp/OH5Ol/daDZc9UiXhOQ5hMqjz7Agf/LZRTkxInZVMf
	 Tx/vJv99eIrXsgMkvdaUN+wfUOqyZEf1qXQjAt0pnQ+4huZMQk+uIUANlDNMNsvLJSGCq
	 jEgk9h4kJ1BZl/LqArjlAlnMYu3G9fjQnRZaOR+h3Ddijek2WYDFBnUwXMPg+khcDiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R3U0e2aLCm/O51Oe7xX+n9VwBeBLKka4Sc1x0m0fADM=;
	b=zba3SSF1wiheEI5VhzyANBQbj9p+vq73VpicWCzJFia7DNqFaTMl9uKAGGxIAc9pSkes
	 5G/ozJZutzLK8v7iPvwrpfdKXo+8Y1uNazhlv59CsNlW3VFXHBF6/ehLS4zxVOCrG5p2/
	 5Gdxu+Pq55IsrxeumCeQp8T3lltpjhppobXsSt1ZVuzfZI3+Jj6HSsEvaPEZhGmo37VOe
	 sl0TIzMh1i1trXl2zcl0TaIdrUDcgAdI4KcTBzJFE1k8AbB/NWmcmUlyv8+0y2rhcXstF
	 pQAGAQOV5kpDeOO7gNhlkHzqu+qbOVOi5A3cgZ8RScj7UKXismJDtNYKCRCiVoViTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yK1yJ70r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B3E606A682;
	Mon, 21 Dec 2026 16:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yK1yJ70r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DDA1F000DA;
	Mon, 21 Dec 2026 16:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869555;
	bh=R3U0e2aLCm/O51Oe7xX+n9VwBeBLKka4Sc1x0m0fADM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yK1yJ70rJNP0eQuJaCif/FoQhmr6DdKKfRtnAdbT1gaJR2Q+7gWzfTKhbnmBmXUYv
	 ULmHDK9eHzR4Lt5sBp2vwt9Qsb5h38/xo0tXqfaMrZbvdO68w8XSjSucB1U9ypOdX5
	 +mYY90YQmvFWsi1glQRFAxRT1t7mW4Oz6bUiV3Mo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xun Ng <tianxun.ng@bytedance.com>,
	Emil Tantilov <emil.s.tantilov@intel.com>,
	Samuel Salin <Samuel.salin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>
Subject: [PATCH 6.18 027/336] idpf: ignore link events once removal has started
Date: Mon, 21 Dec 2026 16:49:28 +0100
Message-ID: <20261221155103.951948693@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -53,6 +53,10 @@ static void idpf_handle_event_link(struc
 	struct idpf_netdev_priv *np;
 	struct idpf_vport *vport;
 
+	/* The vports are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
 	vport = idpf_vid_to_vport(adapter, le32_to_cpu(v2e->vport_id));
 	if (!vport) {
 		dev_err_ratelimited(&adapter->pdev->dev, "Failed to find vport_id %d for link event\n",


