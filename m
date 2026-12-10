Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914018;
	b=4smPhFuhiyMQ3r87BwBNUbhYd/qKaplpz6BmbsspLQEUyZoiUisoATYaFemAiPCpclnU
	 szI7PNZliUVIO+b6aJWvv3qekw/uoaYKxdWTYigSO4+IAvhu0HKr667swi1rITo4mojIG
	 D+b1ZBbyBUYxg3YMVXL/YrO6h+15UN0x2ke47VQDRfGQWI89Hu58ftDVYwNTN/xBYWZzg
	 dh6A3bxoUzPvnNP2UmQJSGF6fyqQ6hBmyVNepaEcLHGDLkegSkeVku62mAKFsFlity6MN
	 6vxMBM5UAQmrpoabNxh5gCCWZ2okIk1pwOdIZ3m0C+a+cMBGkj258xmSmcM+hKa3J+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNXzzcrTEmp/D3jwlPJ9VfdVdCQm2MAzNa8ulg9Eps8=;
	b=1CqX5Sm+d26Bz+Joy7YgO+LUWW3QkDnaKOYLCjLt92MN3aWIjuUergSheGJ0Mqi26iGv
	 fERbk3oPxHRqCkYNO2ksbWqL3hcZh5ZhuAYlR94j+6+AUBGYkVv8kqv1vxSAs1v+lBZJf
	 L1uWz7BAWttCOy0GF+QnIYFd0jHb3KOWFv7FffT2X63RirfkmFjq5UiYn/I414bAGZ6ir
	 hIj23NCyPbWK38ZuFUTF/YtuSwdOq+twrws+7mN+7PaMk1uND0MdSjdPvPkbhZpkCIb7d
	 P8Er92sOwRrXf3YiZ9xu+7CUaBESkmD6cvsmSei8lorg1xr9Swpa26CETEbDhaYuOhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TSk50yks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54223606A31A;
	Thu, 10 Dec 2026 14:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TSk50yks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72751F0092B;
	Thu, 10 Dec 2026 14:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914018;
	bh=BNXzzcrTEmp/D3jwlPJ9VfdVdCQm2MAzNa8ulg9Eps8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TSk50yksvPjGfsKW9dRhE8gRmLq8mQ2eNdvm24BtnWcNDDs8krBf/3LBo3fP+Qfiq
	 Fa73qVy+1Q6Glgheer0wzW6fLpuKe01pIXo+jLh2qop8yqcc6j+E+bKSaYERPU6Zht
	 ga2djlXLyAopsaG1Td46S1W3CycYyhbSaFLdpGYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nicholas E. Andrade" <sdnick484@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 118/592] ASoC: amd: acp: fix PDM ring buffer address on ACP7.x resume
Date: Thu, 10 Dec 2026 14:33:09 +0100
Message-ID: <20261210134035.416773013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Nicholas E. Andrade <sdnick484@gmail.com>

[ Upstream commit a3d8527ed469a31aeeb02c5e52ed89de410e46e6 ]

On ACP7.x the DMIC ring buffer lives at ACP7x_DMIC_MEM_WINDOW_START,
and acp_dmic_prepare() programs ACP_WOV_RX_RINGBUFADDR accordingly.
The system resume path (acp70_pcm_resume() -> restore_acp_pdm_params()
-> set_acp_pdm_ring_buffer()) however still uses the pre-ACP7.x
calculation, stream->reg_offset + MEM_WINDOW_START (0x6080000).

That window is not backed by the PTEs config_acp_dma() writes for the
DMIC stream (scratch offset 0x6000, i.e. window 0x4C00000), so after
resume the ATU translates DMIC DMA through uninitialised SRAM and the
ACP writes to random IOVAs. With the IOMMU enabled, a capture stream
held open across s2idle produces a continuous stream of faults until
it is closed, and captures nothing useful:

  snd_acp_pci 0000:c4:00.5: AMD-Vi: Event logged [IO_PAGE_FAULT
  domain=0x0018 address=0x1ddeee9942398e20 flags=0x0030]

Commit 3ee257aba1d5 ("ASoC: amd: acp: Audio is not resuming after
s0ix") fixed the same problem for the I2S restore path in
set_acp_i2s_dma_fifo() but left the PDM path unchanged. Select the
ACP7.x window there too, matching acp_dmic_prepare().

Tested on a Lenovo ThinkPad P14s Gen 6 AMD (ACP rev 0x71, kernel
7.3.1) by holding
  arecord -D hw:CARD=acppdmmach,DEV=0 -f S32_LE -r 48000 -c 2
open across s2idle: before the fix, IO_PAGE_FAULTs after every resume
and no audio; after, no faults and audio captured correctly after
resume.

The bug was diagnosed and the fix drafted with the help of an AI
coding assistant (Claude); the analysis, change and testing were
reviewed and verified by the submitter on the hardware above.

Fixes: f6f7d25b1103 ("ASoC: amd: acp: Add pte configuration for ACP7.0 platform")
Cc: stable@vger.kernel.org

Signed-off-by: Nicholas E. Andrade <sdnick484@gmail.com>
Link: https://patch.msgid.link/20261109-for-next-v1-1-54a06f391bda@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Added a local chip = dev_get_platdata(dev) in set_acp_pdm_ring_buffer() and replaced ACP70_PCI_ID with this tree's ACP70_DEV, since neither exists in the older code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/amd/acp/acp-legacy-common.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/amd/acp/acp-legacy-common.c b/sound/soc/amd/acp/acp-legacy-common.c
index e4af2640feeb1..5a6cbe50e462d 100644
--- a/sound/soc/amd/acp/acp-legacy-common.c
+++ b/sound/soc/amd/acp/acp-legacy-common.c
@@ -50,12 +50,16 @@ static void set_acp_pdm_ring_buffer(struct snd_pcm_substream *substream,
 	struct acp_stream *stream = runtime->private_data;
 	struct device *dev = dai->component->dev;
 	struct acp_dev_data *adata = dev_get_drvdata(dev);
+	struct acp_chip_info *chip = dev_get_platdata(dev);
 
 	u32 physical_addr, pdm_size, period_bytes;
 
 	period_bytes = frames_to_bytes(runtime, runtime->period_size);
 	pdm_size = frames_to_bytes(runtime, runtime->buffer_size);
-	physical_addr = stream->reg_offset + MEM_WINDOW_START;
+	if (chip->acp_rev >= ACP70_DEV)
+		physical_addr = ACP7x_DMIC_MEM_WINDOW_START;
+	else
+		physical_addr = stream->reg_offset + MEM_WINDOW_START;
 
 	/* Init ACP PDM Ring buffer */
 	writel(physical_addr, adata->acp_base + ACP_WOV_RX_RINGBUFADDR);
-- 
2.53.0



