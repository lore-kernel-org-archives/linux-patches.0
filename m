Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438935;
	b=sp7pJ0tChlC8bIxWCBpzV6xA3Nt6+B6LeEswkPCNw4lK0qoBQLX7Kyf/C2uNCq97vc8n
	 rvvh+BOJl+V9hY1i4izM5occhNhnUl5YM/ufQAv4NbrgYcRdf1WhdWZTDuopSeS0eYgtC
	 TfhnIyr1KIJRHWFBUIQXOhLjeg9mfJ3lc6tWERnXeTPQUP8xBm+1K4dFG8ikgmPnz208g
	 xDasvFE8PIaAupAfdeu15gNjWVaYMhW2koC1G8i9xJNkjyuCCTNQ+MmHopMHHT6cke9HX
	 /VfyZCz/Jjvgf+W4KXlsanKMlPFawbeZawCmvohv3aaWYTWOvUADOmUMQWWEd9aw0MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438935;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VycsPqzdKJxdv2hWrZMI7rcwsFzrX+IiIuXgW1lzkjI=;
	b=t85NDRHgGrRiodkaYAykd5Q/KduAFSOMM7FOUZa/Ta1t8JcqIUpBbMa4hfM6jRA+WBTX
	 3xSzxo/E5jGjtnsjhCxzG+swwlYVixkYr48ShUeJdLO6CKCI6eYm57h90OhgzHUFOa8tb
	 HOypoZ4Px7qvwbvkw6rkV+nmw0l+Lfw2sUGzxMatrSF/8aSUluHL3j7ga1K3BvTsVQ5yE
	 r+nfOjlCI30pu31G7rjk4FU7ayNx02FB4y3jT6DZlHyr5BEtZKkaz7jIurQqxgabYElAn
	 981OfoHTWwF8OnmjeDtNKIf1rw1yA9AvwzHKTwY5QNIGAfa1KmYED/AxLGRT0GOHLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OqmG2O/C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4FB606A31D;
	Wed, 16 Dec 2026 16:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OqmG2O/C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3AD1F0156B;
	Wed, 16 Dec 2026 16:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438935;
	bh=VycsPqzdKJxdv2hWrZMI7rcwsFzrX+IiIuXgW1lzkjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OqmG2O/C3ZkgWPmxT07Dl8no1EtJxJ5X+SFVgWnkCXp7duoadRrE95dS/cTV0KyxF
	 4GmdDmzvDSSaWgo/S5iktTG21hnsqUupcLNCUrRN3z8Hj1fA8Nzefger9pAj7LBMnX
	 YPFDXXp/poXrh9vziYcByeO5QHbHf7xEE7PdwHFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Guillaume La Roque <glaroque@baylibre.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 6.18 512/986] drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
Date: Wed, 16 Dec 2026 15:46:11 +0100
Message-ID: <20261216145341.267195125@linuxfoundation.org>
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
 


