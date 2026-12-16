Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435181;
	b=RT8wAV3Anmqy9Cd9bpZMTcbzyNgpEwYG5p9DE4F7jmr508U2ti9U3MaLdDWcKuggs2AK
	 +CaugJnsd12rHnx3YOAEePhozrK8HuTosJqB5tGcQ6gsTebz0JBkfaKPjPbsx/JPe2LXL
	 H5+k4pPH7qD3ngSQYTZC0D4IL3flZd/P+2sYs1JR8LEvKTbDkg5wXzUMDt9pibrcZYLTn
	 uEbvpFj04jNCqcajg6OMev7MZIFdQKCvKqNvYljWidNt/rPm9hsd4OEY11XIGIh8VzBHV
	 Tmv94VbTjM5dAIcMhEDvYX8JpOYunQxxRyWE2pmp6gXZqCylq0Mh2EONZ85Y24KglOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HoQnDL9fKQgoFSateqQ5HxVLobhDVL6lkzxxdeFEMjc=;
	b=uZ0E0QkiOcpst0IBh/I1VgkphL8HlfaHdlVc6obqSprfCfdRrj8alajQgYsdjorm7shw
	 HJ2bkvKIQMo1nXr8WQ2rp4/9iq1B5dQglVKSvbyrV4xfh2fuGxgXfA0zQyY5GZEUcLV/s
	 bsZrDhY/8HJBYqOvrBBZM8fMmwPK9lMzpGU91MPf9vJqYKwJ+j+ORoLgRD5hmYStE0mIi
	 vPp8Ty+9YL13dDmj+n7CjEVDiwVedfrLvabv6cREKk1pAqRSapBwRT/LEIePwRqiM60n1
	 ir/+BS08NtPEYmtWfqkzROTznnfa9JiMiH61qJFPuA5cEPTGydfdexxfFJXL6BrZcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrUzvLcl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A80606A320;
	Wed, 16 Dec 2026 15:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrUzvLcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD2971F00936;
	Wed, 16 Dec 2026 15:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435181;
	bh=HoQnDL9fKQgoFSateqQ5HxVLobhDVL6lkzxxdeFEMjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrUzvLclRw32/AOTJUD8LLXXJUOpAKZroTBIzJnjWkaJaMa03CcJ/ECx6vWmZiJnv
	 a0yPJ+IFOlxBCxqbHI4dGpkoOX2HMQm+qyuvgqO6qRns5iUz084RVUg5toNlMY9Scx
	 GRO9GRGZx6lxiI2R430d6htqEp8F7cWlT3hmptV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Guillaume La Roque <glaroque@baylibre.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 7.3 0607/1124] drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
Date: Wed, 16 Dec 2026 15:45:48 +0100
Message-ID: <20261216145357.818575506@linuxfoundation.org>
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

From: Ryan Brue <ryanbrue.dev@gmail.com>

commit c8f6ef3d41ea781227869e11a625a6fae574af57 upstream.

The firmware takes "prevent all overlap" from bit 1 of a compute
command's flags; bit 2 is FORCE_TPU_CLK. The kernel has used bit 2 since
the FWIF headers were added, so the firmware has never seen
DRM_PVR_SUBMIT_JOB_COMPUTE_CMD_PREVENT_ALL_OVERLAP.

On a GX6250 (MT8173), a compute job overlapping fragment work from
another context hangs both data masters. With every compute job
submitted with bit 1 set, a test that hit the hang on every run no longer
does; with bit 2 set instead it still hangs.

Fixes: a26f067feac1 ("drm/imagination: Add FWIF headers")
Cc: stable@vger.kernel.org
Reviewed-by: Brajesh Gupta <brajesh.gupta@imgtec.com>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Link: https://patch.msgid.link/20261120-rbrue-suez-pvr-compute-overlap-flag-v2-1-ca2b0d3adb4e@gmail.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/imagination/pvr_rogue_fwif_client.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/imagination/pvr_rogue_fwif_client.h
+++ b/drivers/gpu/drm/imagination/pvr_rogue_fwif_client.h
@@ -74,7 +74,7 @@
  * Flags supported by the compute DM command i.e. &struct rogue_fwif_cmd_compute.
  */
 
-#define ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP BIT_MASK(2)
+#define ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP BIT_MASK(1)
 /*!< Use single core in a multi core setup. */
 #define ROGUE_COMPUTE_FLAG_SINGLE_CORE BIT_MASK(5)
 


