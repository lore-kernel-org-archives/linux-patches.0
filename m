Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868483;
	b=DtEoAN8AYrXy57Cg/ZNqayGePaxb7IICSlWgHbFCMTVraPsphndfU2s2AlazIDKFpgeo
	 oXig3un+1ZSWkrifuzJp6oQqMvBifqdtRW9wmU+BF7lc4fkQ2lOVwkP4EY0ohjLrXbuee
	 Y9UvNkyIRiQftBya37bjHWHFwu3gmMPuHG6IcNcW6HsBrgq9qG6acJqkn1BZqrYLm3j45
	 Q5bqmLbSP6GspRBrrnCLIiTy0HK7pc1V26RydnJRhLKsX9pDMytUX47cKNLlGyIT2QqBH
	 dLcB8BWmQD5+pAuhJshEvDhdftJ3XKyeTWnMDgaGCdMwsgXlWZcUD96XCKg5hACJHPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaustDi9WvIJllq7rIvb6vYlpw4DcMqT5p2NFteGzbM=;
	b=decxg6n6W42OCZEFmDDHIKfrG918XBfNNPXK1+tzcVXI9CgAzR+yac93lNm3UevOic79
	 yYawYtboKUER2tz/Ercg3xGi20lq8QCVp6DNLPdG2Ww/FQ2Qic2ASnXzI2GNdkkP8gWcr
	 mwL3z9yp0MkNMLwyS6ToYYlDinEsaukenzb0q0aUKdlf7aGYvvaWy0akd6VbRFCVwYxe2
	 yQpSCqmCdfOstXUiupPy/36prBvS7qeHMR5d73/ZdRm9EGpoL5HMGosOAb07Ulwf4L4kG
	 RX5+JPeozpVX1UO51aqPHw8ELmy9w3si+kUokZF07pXhW0OoBerIOMggVY8QtgzkEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tdiAxFSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997AE606A334;
	Mon, 21 Dec 2026 15:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tdiAxFSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62D81F000D9;
	Mon, 21 Dec 2026 15:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868483;
	bh=eaustDi9WvIJllq7rIvb6vYlpw4DcMqT5p2NFteGzbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tdiAxFSppN0l/oNDt9+/olqDCL3SHOhWkZB6PKNLp4Xk42yNMj2UhrsUpNNZqw8jV
	 hmT0OuavvVCwNLXcplamaNUXyKx9lL3YPkvEdzzE061HlSlw9Aqyt6LZ31Pr0BxsqZ
	 bGepIK9HZsSF55UOGxvTOAwnsEmR7/xLKSu6U+Vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH 7.3 016/359] Drivers: hv: util: Fix transport teardown on util_probe() failure
Date: Mon, 21 Dec 2026 16:48:36 +0100
Message-ID: <20261221155106.384674878@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

commit ee553219316d2012856d24e2bcf47c750030b64b upstream.

Commit 07a756a49f4b ("Drivers: hv: util: Avoid accessing a ringbuffer
not initialized yet") moved the creation of the KVP and VSS transports
after vmbus_open(). util_probe() still calls srv->util_deinit() when
vmbus_open() or util_init_transport() fails, and hv_kvp_deinit() and
hv_vss_deinit() destroy hvt unconditionally.

On the first probe, or when hvutil_transport_init() has failed, hvt is
NULL and hvutil_transport_destroy() dereferences it.  After an unbind,
hvt still points to the transport freed by util_remove(), so a failed
re-probe frees it a second time.

Skip the destroy when there is no transport and clear hvt after it.

Fixes: 07a756a49f4b ("Drivers: hv: util: Avoid accessing a ringbuffer not initialized yet")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
[hamza: drop last 2 lines of commit message]
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hv/hv_kvp.c      |    5 ++++-
 drivers/hv/hv_snapshot.c |    5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

--- a/drivers/hv/hv_kvp.c
+++ b/drivers/hv/hv_kvp.c
@@ -825,5 +825,8 @@ void hv_kvp_deinit(void)
 
 	hv_kvp_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }
--- a/drivers/hv/hv_snapshot.c
+++ b/drivers/hv/hv_snapshot.c
@@ -456,5 +456,8 @@ void hv_vss_deinit(void)
 
 	hv_vss_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }


