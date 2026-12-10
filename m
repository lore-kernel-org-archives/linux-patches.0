Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910915;
	b=BNzgRk8n5T/pHwao1hwCmY8OZDaTAFmzo4JnoMTKAJ74p2hkL/QgtakG9neWMojXRty6
	 gDg8ciGZ+nuuZDqJ/4MlOHXXApRNMVRSCDJ9Ns7q1m8zlveqp0WVJczIOi0vN87YOXc6G
	 /ojl+pAyEXeRANNVX1E3hbZC9yXQwiYSPY2M5gcCfWfKqpDl33huazFG6DbntSUUrA30W
	 LtpoKV3n6IyUXiEsJDIhWZZyLEIb8tNZxRBJN+UmlgiYwNPDvqrLKzv0uG0IThrtcpPsy
	 Gt9AYxZHPez+JxU8qn+TbtYR5E4/joUXhtfywXLstlqQKYGDYOwl1NFrIg+1iOMFBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iMh5Np0nLR/OX4B2mrlQSR+v9fDoQp3WKp3o+2zal3I=;
	b=O7KAngo3VzNubkc507p9MRfr4lM7yl/HwZj4Kbrv7lUqcmm8dB91+juqJlg17OJyg/hn
	 29MwSpArPqiK9RcXYIxJax49EV513STX/9+lzXf1yn2PbnLhlytz7/l/es82oxlgM1seS
	 bs53E1w5UFo1/SiWQfSL0opVmGvB9FDFDRvb1dooYLP2vU1sTXTD+u8g7DS6OzyB6E++5
	 SyzRBjO29Qp06HjnAgj7omyFRgo4v1KQ3K3q+sPhqDQ0g5eiNv/VpBcmEoQ65Tgy2CL/9
	 tOdtEAkUZRbx/41ZvOtSy9lX9SFl6hHVIpthSzmTN8gFSj90lOdFNH8dYoLaFZGSdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=coV1Yeu8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5BF606A327;
	Thu, 10 Dec 2026 13:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=coV1Yeu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05401F0092B;
	Thu, 10 Dec 2026 13:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910915;
	bh=iMh5Np0nLR/OX4B2mrlQSR+v9fDoQp3WKp3o+2zal3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=coV1Yeu8Iae92rIctC99TQJQt5ySuV/O5T3Hat0asRzgFaaxEydLQJdc5sbCogR/q
	 +/5yjgLyxb+xglD3NVlvnANFXGG3PnKerBf4kOGa92Yw8l9D8t3RP4Hw8/53VT5MXp
	 5iowflp0mBMpqhSP2OQMQXDIUTt/TmExx9cdLjHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 280/509] ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()
Date: Thu, 10 Dec 2026 14:37:07 +0100
Message-ID: <20261210134030.769007087@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ziheng Wei <zihengw03@163.com>

[ Upstream commit 6649289ce691dfee787c3e5f3467f7cfd8bcec2b ]

fcp_ioctl_cmd() allocates the request/response buffer with kmalloc(). If
userspace invokes FCP_IOCTL_CMD with opcode == FCP_USB_REBOOT,
req_size == 0, and resp_size > 0 (up to 4096 bytes), fcp_usb() returns 0
early on -ESHUTDOWN or -EPROTO without writing resp_data, and
fcp_ioctl_cmd() copies uninitialized heap memory back to userspace.

Allocate the buffer with kzalloc() and zero resp_data on the early-return
path in fcp_usb().

Found by LLM-assisted static analysis and compile-tested on x86_64.

Fixes: 46757a3e7d50 ("ALSA: FCP: Add Focusrite Control Protocol driver")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261130103301.1383807-1-zihengw03@163.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/fcp.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/sound/usb/fcp.c b/sound/usb/fcp.c
index 68bb7eabf1072..34a363d331038 100644
--- a/sound/usb/fcp.c
+++ b/sound/usb/fcp.c
@@ -248,8 +248,11 @@ static int fcp_usb(struct usb_mixer_interface *mixer, u32 opcode,
 		 * reboot request
 		 */
 		if (opcode == FCP_USB_REBOOT &&
-		    (err == -ESHUTDOWN || err == -EPROTO))
+		    (err == -ESHUTDOWN || err == -EPROTO)) {
+			if (resp_data && resp_size > 0)
+				memset(resp_data, 0, resp_size);
 			return 0;
+		}
 
 		usb_audio_err(mixer->chip,
 			      "FCP read response %08x failed: %d\n",
@@ -585,7 +588,7 @@ static int fcp_ioctl_cmd(struct usb_mixer_interface *mixer,
 	buf_size = max(cmd.req_size, cmd.resp_size);
 
 	if (buf_size > 0) {
-		data = kmalloc(buf_size, GFP_KERNEL);
+		data = kzalloc(buf_size, GFP_KERNEL);
 		if (!data)
 			return -ENOMEM;
 	}
-- 
2.53.0



