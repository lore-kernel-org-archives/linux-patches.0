Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915775;
	b=cVfVx3jQrXbXkadYlW6n/XmGmgx18FivBMBjqJvxVU1WfV98vDpycB81EBbyCc5eXaL3
	 OudxFFYAcPNSOuoVqfDY8h4QWkFQbcd9Uc256jDRgehkITmvcbxf79ioqgEYjiZu/ipKc
	 ZmmOtbYpkGIND+D8Z7nXE1jHDuZiVad4VUpyzCYYPfC1HuDO1Jg/FXi9oAEo1h0RfENTy
	 iQ0RtSlTVcdCEitacSqjVUf4pLLbHn09+SVvoXgmo6ceqtE3+jYyTgY5ZPjRUIeX2YIW3
	 RtWaMKuHdseiu/s6SFGEL7n8hdYYgBHPHvUIdlFipaSitCIMAtQ/Fx1vNuUCRbZWzAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CaSyiFFvL7+iQ7gY/IvLgatbO109T3s3yqaNIZlsesM=;
	b=vFpznYdzTFXm0LfjFQimU8PMf23MMak2WvcMi2M1eAbh1u5hwqrI11s9IY+/R5MOVYZ+
	 Vy+606dwL9goaIvgbMZ5I4TyHQEF3v4NryH4JrI7HsMRfAjSy1hGIECv0SppfnJU5c3sW
	 EzgcfGlSQfQUhODJrrYHMn7DbRsYCFM+aKUN1zfUzLz0KqAF7DkpeaJLYpemlEGAFzLwo
	 P3FMST1xUOjKBlvpwIgo1bCjEhAWDC2rAvp+7HT569/YEnuhyvhKwjU5ecKC1rNYR5mi3
	 hGCERMmAo1MlBjPATRXxSAsmF1JQxh1z65oLz9CsKXlzESGwNtHDyJwgEBK5XnfX33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ts6f1G0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5883606A31A;
	Thu, 10 Dec 2026 15:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ts6f1G0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44E581F0092B;
	Thu, 10 Dec 2026 15:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915774;
	bh=CaSyiFFvL7+iQ7gY/IvLgatbO109T3s3yqaNIZlsesM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ts6f1G0MqZh7UDP0bH2z8Wb3T0Y7b0+kFVKoolZemCVmymGc4FBFwwDbmRmCObO8s
	 Z3Cy44fSBwGxtdL8kA6hvQ54IFCTKrBfwwHVyw1DDSSQdm34Nu3OOH73A21T4v5c2P
	 bnDw5ISWjmbl/4wXiFp8A/Adi1YEMolesAb5MtXg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.6 151/502] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Thu, 10 Dec 2026 14:34:59 +0100
Message-ID: <20261210134027.212386869@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>

commit 6112677a4669683646ec0a73d8e4919573490e86 upstream.

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Link: https://patch.msgid.link/20261128205832.18165-1-jrodriiguezgmaker@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/amd/yc/acp6x-mach.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -587,6 +587,13 @@ static const struct dmi_system_id yc_acp
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
 			DMI_MATCH(DMI_PRODUCT_NAME, "OMEN by HP Gaming Laptop 16z-n000"),
 		}


