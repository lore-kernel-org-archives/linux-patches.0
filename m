Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435313;
	b=rNvFgoVsL7ysZ72Knrlgx0dXMvs8dtqE2Blz2p92C/yN7Cyv1m8UrHgIWTsyGzDqIiYS
	 GQv4OBgNjsA69N7Vqcfs5Z6wO5zSjqdG1CRlA9T+6efqxW9GMXtwX/QdOubhvG3JfZBA+
	 hMfcWNTBM+EoRGBc6J36CjPuEjXGKbZR1St3BHwneOFu9XI7G1GRuxaEQRLCB66FTyw7K
	 9Qn3nuuQ24D5V+TorWVJYFYJzglZo/uNza5m8ZHOVbHTy/ItNd+c5XbPaozYyG0AJyrOn
	 TxMQ/ps8HOPHvYXNVV1YcYxCSb4Ezfyi0kiYs0rVarPJeM1lk0SdHYanznHRQCOTFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I0Eb27xmP4fb7aXsTQ2pnXNFh8oGqZXzeKaLKxcXa1Q=;
	b=euJMyj9zcfqYM2bHhDcpt46iGlog4B56icqysI6Yt8UjNcs2C7qFgRsZwnf31Aymur81
	 0N+RkGCrtH01+i78neJroLqO9oF79Jcagk/XK0PitthrkiSvsbnbe0MrPdMGccibl81GE
	 fRouLHKHE7XS62PbgXOoU4cNxWDiKE6Q1IVG6FPsONp6aqNw9gZrZP3q5BUjB2D6YXLx8
	 twS2VN1iQvQgMhS7+qF5BacySTMV0G9PYyWrutW+li7xIthtmLNr3n3cuV/8IVD+uyxkn
	 mUrTk3d+y3AFEwKuow/5+izNHvV7/xZMrUGgXK/aZjhXCv8D1cMvpvzcRHq+7+95zqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Idtgv/6w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F077A606A31D;
	Wed, 16 Dec 2026 15:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Idtgv/6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50EF41F01562;
	Wed, 16 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435312;
	bh=I0Eb27xmP4fb7aXsTQ2pnXNFh8oGqZXzeKaLKxcXa1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Idtgv/6wv0bYSJBz4/xHW2RkQVftMXXQ9Tk3f14Xjk0zXWX0tjsY2f5dk/menS8Wd
	 JMrFwpQtvJGhIwsxeESRJ5TnhFlcW3jixHv3CdsDFl3B5QKbsnulVbPP90HYrvcn8j
	 BBK1KRC7VkUikI9YNscDNkP+m7yUH3MCzQgmxflw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Francis <David.Francis@amd.com>,
	David Yat Sin <david.yatsin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0653/1124] drm/amdkfd: Correctly handle multi-xcc mqd size in CRIU restore
Date: Wed, 16 Dec 2026 15:46:34 +0100
Message-ID: <20261216145359.016995879@linuxfoundation.org>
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

From: David Francis <David.Francis@amd.com>

commit 8a37614bcd382da36337a271b8945d0dc0cdb111 upstream.

kfd_criu_restore_queue validates that a CRIU restore has the
correct mqd size, but doesn't correctly handle that the mqd
will be scaled but the number of xccs.

Change the check to handle multiple xccs correctly.

Fixes: f19d8086f664 ("drm/amdkfd: Check bounds on CRIU restore queue type and mqd size")
Signed-off-by: David Francis <David.Francis@amd.com>
Reviewed-by: David Yat Sin <david.yatsin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit a69db917063c539fa09325ea22f3ff7b0626b478)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -1039,7 +1039,8 @@ int kfd_criu_restore_queue(struct kfd_pr
 		goto exit;
 	}
 
-	if (q_data->mqd_size != mqd_size_from_queue_type(pdd->dev->dqm, q_data->type)) {
+	if (q_data->mqd_size != mqd_size_from_queue_type(pdd->dev->dqm, q_data->type) *
+			NUM_XCC(pdd->dev->xcc_mask)) {
 		ret = -EINVAL;
 		goto exit;
 	}


