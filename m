Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441508;
	b=Vjkx8GrNv7K3Eb20Xpll6INgUHjbZklFxClNyklKwoUvlZSjPQCpvqmftIIVqap2qNS5
	 fzAy2AfCrUOGu2S6/fTqFLA3Th0vCw31ZX86zJp6sYaMw341DXwERHig0mFnncNzbmdo+
	 vFFw86V3tOX3DucyheFv7Mf86GfY/MmCb2hiSejzuLfUjRslrSIyHhx78du+ZfBhwEV86
	 lx+Ur38Peno6658biemPUb8EQj8RfRnu8PnlrnSRN2XuITd/JLC34YMR6+L5ADXHuS6HY
	 gDYuZc/4/9BhUo1FeZBLzEFOZhOb9mavfTATe8Uog5rT7RzZTij5BnNft8/Ky0VhsfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqlq0KZNB4LymRAHefzxWqxfv7c5nMCAmG8WYqpDBi4=;
	b=eCka5+wGk7BT4G1vds2NtJz5Qan3yAXNZuV9f+jFSNfPWww+G1UUVhtEzKpdygVBs+YK
	 QprvS2hB6V90BE0K/p0PbKD3UDvR8EcAUb8/lPunUS148H4uziSYH0a0qGm9tCvf1tI9t
	 +h2Qn31YQ4zUlTU4QXBBEvnwurTB5DT/BO7DNxkYh41EFLdrIMypEIc3ykpnJVrbsXnsy
	 RYEblZ8QxecDcpJc1Wf33fyai3GPTFTj925IPkz1B8Zj6DwRgKJmjxXiZ1tF6+T7AETrE
	 pXYZPTzHaQvm9GT5mHJOvKybipdMszJ834wH4HQ5JKlb9zVvETZ8vlLkV7NXO9+7tGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6+gcBv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D82606A31D;
	Wed, 16 Dec 2026 17:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6+gcBv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FF331F00936;
	Wed, 16 Dec 2026 17:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441507;
	bh=dqlq0KZNB4LymRAHefzxWqxfv7c5nMCAmG8WYqpDBi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c6+gcBv1Le4fTWbOK0HQRKZJRmFOaoWrD3OGaEspM1NqBeOMPum1VmaiNkBbL/7n1
	 Yys3UaKpH7vE4VauK93ZgafUSPLYp2RMxb2jAvrQFNmFBoUM76LWj7xp0RDy/dRpKP
	 dCeUlpRFSF6qr3EG7UeH8eSBAAOjHKVZEYH5t8/8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brajesh Gupta <brajesh.gupta@imgtec.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Guillaume La Roque <glaroque@baylibre.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 6.12 449/747] drm/imagination: Fix the value of ROGUE_COMPUTE_FLAG_PREVENT_ALL_OVERLAP
Date: Wed, 16 Dec 2026 15:48:39 +0100
Message-ID: <20261216145318.233693270@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
 


