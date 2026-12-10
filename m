Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917114;
	b=Gxrop2KSqfa2+1TJmk2HvXT+6Uv44UIi3gApwXnVw3ZRUTOhLGIgbMSL5JBrmFnFwnHz
	 Z+KCat/m59nR+gpVJvfcrg+b01IwCp21qOKhwsg9tOjW97R4GezBFtubN3YmDl25jsPSe
	 hdex5m57w4EEbmOsYzNhdEOjaS52ZIC5yOYvmQqBD/aDx2Z44TR0BvjXvL4/L2eyrnC0V
	 zoIDKgBeefpOe8HFG7Xnq2MgCCxV3qxlplWiKyWGvDbAayeaGqNh/MGT8elkqIJ3SQJY3
	 b+3+az0nhPqGe3Esjx8Skinb+saooaasJ0XYKzwLm5peg/31FcoCpQr0hZzC1+zMuKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YBwYHTKMR4azZ+y6KlWvq4eqnyYm8pFYn8xDrowN68c=;
	b=sDrFeUfSVKPMYraWRIKp3v5WucdE6YU6zuBloN2b6mB2qaagObRfUhMOdYkYT31980DF
	 uCNihVUrXHa8KCA9DKfsaYq4Bms1S4tPSzyfqkwWZnkOWIhOO6ukSWrB+6xA5yNCuwKzd
	 iUgAwZlEWpYrVv6NcPjJqrUk3kvgmsI7ehGhClEizeMWXLqTw9YmKe5pslvqT7B2qmBRS
	 GfgKfem+4K9BVSekCImSAqomimnm3qNj/svo/FPCN1xFiNc3H65S5wRxMHIdYL5IKrQqR
	 eu1FNbE6YSAOdrsqW/ue7oDxFFy9OYizVyaE4idS4gtXuCQ1SUuBIZ+KA6oihf2HGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ExHgjaoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B99606A31A;
	Thu, 10 Dec 2026 15:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ExHgjaoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6B81F00936;
	Thu, 10 Dec 2026 15:38:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917113;
	bh=YBwYHTKMR4azZ+y6KlWvq4eqnyYm8pFYn8xDrowN68c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ExHgjaocsH9vSpiZ8eG7DIYh2DMomn9iypZEifG6pXhVm4HWYwfj+K6kXPuA7D7bl
	 uCZzYvUIqybk/IIBY2M6G4+BxoK80J7J4a7qDqbVwciMRHGgSCNff/rPkuKZT8t9h3
	 bYqa5hNpYrI/rjV//xb9vh9saMgFnV1/sf7UumiM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.1 116/443] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Thu, 10 Dec 2026 14:35:19 +0100
Message-ID: <20261210134023.112700257@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -580,6 +580,13 @@ static const struct dmi_system_id yc_acp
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
 			DMI_MATCH(DMI_BOARD_VENDOR, "RB"),
 			DMI_MATCH(DMI_BOARD_NAME, "XyloD5_RBU"),
 		}


