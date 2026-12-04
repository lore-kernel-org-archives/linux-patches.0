Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385386;
	b=Rdq6jgaWM3k88kxxCrFMBw/15kB+x3Cw2HbdFy1fzrKTaZzBt+dJ2PTXQGN6V9PN+Tfj
	 ftdXAPzHFrThWz4rIF8ujr4HGFbM2qysNBMiyl6i+wxUIXsBEEid8YYl8dgrr52CLbSaR
	 AMHDtA+aQWBGSfKf8ZFksZfJGxev28GJsK5oD5zIXoQvVgNO3ZL3MlvRnKeM6fiuHtCVz
	 tw5DS/GBnWoXxvFsN6eMojj3+2K2VtlZx4J6ZMCEEO9Ny3/uRsAV2P/hw/+ct7/zCk4fL
	 1avo6hNGLkchB5esLQVUH2fFCNg44mI4SPVNenfiRVGxgKvg8BBW2PFI32mNzcoYO1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lh4ojgjihp5TAXy8teOAQRFOzVH+oLX9++8qP5du8CU=;
	b=cH9jWD0oh/hd3QSQlYPbk2weCuNy17lXu5js6N2zI8UqOl2qWZCnvPveFDXC3fElY8aZ
	 iuZJEq+8fcbIxbsG/KgD+dYI225+yb2PW8ZETKsoEf/RoK4enrhATVj0XAqrR17HtcdC4
	 Je0g4n7ZD9t6cd4pY2aqUJsZqMMYpZIRMDzCdlBy7xeQS0AmD0iuRMG3c5WaPgul8Z5J8
	 8N6Jvf1FmVDEDF+hS1CTA5c/IlmPA5cCE/Ru2igolIAKhxj94vIUVRHJvknuJYN4GBfy8
	 Asc8G3JS/lmzQUAT9RO23sFz+OVLtauVZLTQ7s0DixUGxRPzR94RpgvEKIEHI7dStZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTwg5chv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443D8606A322;
	Fri,  4 Dec 2026 11:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NTwg5chv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A637D1F000C2;
	Fri,  4 Dec 2026 11:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385386;
	bh=Lh4ojgjihp5TAXy8teOAQRFOzVH+oLX9++8qP5du8CU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NTwg5chv2BiCp+n9AID+ZQ3HGJM5TXgkSkfW0CY6uDKT67KocP614qgzEuPcTwQc8
	 Ql0xS/G1gC8HB74D3F5NYxnrjlkHuQ4F+MYY0zBqlcVwEHBrtrkoofp5Wf3lbtUolA
	 OX0T+GGFo4TArUjXfttWrfFq48kRA3M7GvVJ+l1s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baoli Zhang <baoli.zhang@linux.intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 0534/1167] ASoC: SOF: ipc4-topology: Fix pin format leak in process widget setup
Date: Fri,  4 Dec 2026 18:59:21 +0900
Message-ID: <20261204100715.963370119@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Baoli Zhang <baoli.zhang@linux.intel.com>

commit e5c09fe3f9c8d9da33b177ee432db15b6ab46884 upstream.

sof_ipc4_widget_setup_comp_process() allocates the input and output pin
format arrays via sof_ipc4_get_audio_fmt(). When the following
sof_ipc4_widget_setup_msg() fails, e.g. because the firmware does not
provide a module matching the widget UUID, the error path jumps to the
'err' label, which frees the process struct and clears swidget->private
but skips sof_ipc4_free_audio_fmt(). The arrays are then unreachable and
are reported by kmemleak:

    sof_ipc4_get_audio_fmt+0xc9/0x420 [snd_sof]
    sof_ipc4_widget_setup_comp_process+0x8e/0x200 [snd_sof]
    snd_sof_load_topology+0x71a/0x840 [snd_sof]
    sof_pcm_probe+0x77/0x120 [snd_sof]
    snd_soc_component_probe+0x21/0x60 [snd_soc_core]
    ...

Jump to 'free_available_fmt' instead, as the other process widget error
paths after sof_ipc4_get_audio_fmt() already do.

The other IPC4 widget setup functions (pga, mixer, src, asrc) free the
audio formats in their common error label and are not affected.

Fixes: f9efae954905 ("ASoC: SOF: ipc4-topology: Add support for base config extension")
Cc: stable@vger.kernel.org
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Acked-by: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Link: https://patch.msgid.link/20261109005604.1004362-1-baoli.zhang@linux.intel.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/sof/ipc4-topology.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/soc/sof/ipc4-topology.c
+++ b/sound/soc/sof/ipc4-topology.c
@@ -904,7 +904,7 @@ static int sof_ipc4_widget_setup_comp_pr
 
 	ret = sof_ipc4_widget_setup_msg(swidget, &process->msg);
 	if (ret)
-		goto err;
+		goto free_available_fmt;
 
 	/* parse process init module payload config type from module info */
 	fw_module = swidget->module_info;


