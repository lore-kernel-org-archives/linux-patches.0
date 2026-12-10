Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912265;
	b=vHwQyrCmgZf0jqHEKx7iJbGi38nZkVrl+9VlMw3qXGTaqfMS09LldDgXyd1Jhd+fRw4A
	 4p2Z4zKulmNowClGBw1xyCMgMd6x1HXVAOAqhXCx8eJgxv3xQ+GQNXLyaI0eaBUNV2HLN
	 FfgJJtI8NvyjWb7kEVG6gQijeb1nP90dq9ZeeNj7jLE7lluUXCRuSQFMXbpUFFKGYry2d
	 esN4SU1o1vfbZw4ZkPP2OAcghyyQlrI5v3tm4yw6Wv8UZSnjVCTDCHgqVa6oXct5UB22h
	 +FxK5seoBoia3u8mRfQHWSFc4ofQm7Ch6Qn+i2MuaOSxEj1RCzTp5c23nz54RLOw3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oUgcxg3366gDgyZ5RDj39inHxYiwhuYLGuOmGS9cGqE=;
	b=Ybw8u3F8y2IyNhH+OFs9DEv2iP9/Uu5oZ/6nMJZ+rABUP2aPrhz4LZlT8ssdlnvync5O
	 uQoWRIJBIYiha48w7yiGTMd3oXIRkeYsMWPD7QGvvdYqRAN/4uFOX5zKHWyuGZ7I0X3+Z
	 9vMq3uxGfd0fy2rp7CJe65P/giEX3fkRbZgNaPVIMtNQgq073l24yDDVjxglt4PsxQtQg
	 zfDGQI6CMjvrQP0ZFX3RbAkokLJL7qjO0gAl7JB/dDViec+ZFYnuffj+UUGkwG/5iIsK/
	 JT7A3TKxWBFYjxIq9BBTFMAGfPfFb47H5fhVwUmw7FC9/t1DsfyBH7vWJMYOViDZD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2L1mYL7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE05606A31A;
	Thu, 10 Dec 2026 14:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2L1mYL7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D331F0092B;
	Thu, 10 Dec 2026 14:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912265;
	bh=oUgcxg3366gDgyZ5RDj39inHxYiwhuYLGuOmGS9cGqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2L1mYL7UbcVvFrBJRLkQ88uDhRHLx6ZfCA+uoi58jSaLh3pe2M11MP/Ig9Y8ANcVB
	 /kfWjkOTOgVO9QXXBcD42wJUOr8rur8uS/vP17T67mGnnTpsKSqt9URRRPoA7QkkG2
	 CW4793ArdaaQVcXStrmXhM8KlKB1eLP3jKmBEcb0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 253/588] ALSA: FCP: avoid leaking uninitialized heap memory in fcp_ioctl_cmd()
Date: Thu, 10 Dec 2026 14:35:25 +0100
Message-ID: <20261210134038.592417597@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index a17bf0028a8ad..b0489503214b5 100644
--- a/sound/usb/fcp.c
+++ b/sound/usb/fcp.c
@@ -244,8 +244,11 @@ static int fcp_usb(struct usb_mixer_interface *mixer, u32 opcode,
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
@@ -581,7 +584,7 @@ static int fcp_ioctl_cmd(struct usb_mixer_interface *mixer,
 	buf_size = max(cmd.req_size, cmd.resp_size);
 
 	if (buf_size > 0) {
-		data = kmalloc(buf_size, GFP_KERNEL);
+		data = kzalloc(buf_size, GFP_KERNEL);
 		if (!data)
 			return -ENOMEM;
 	}
-- 
2.53.0



