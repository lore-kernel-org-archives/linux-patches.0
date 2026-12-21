Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869483;
	b=K+icQmHdohtZji7bSrbVO2H8hJRzWC4nl9pbdWNfQwxALbM11FXRZNv2qKq7MikHL2bW
	 XonWzo7DHYiXokrO7DexVO8EKU6J6FR30hERfmQEc1WTc7o7q+xNJavHt0Mpn308MfLjs
	 1LQp9FXMGrqwPjS5+uXmNwa5wDO0FHdlG8HAC5HBgP+Mzin7TDO8v/7mNNcvQc0ZUdDoR
	 WlVSKvFOGwx/lujx3QGVkPVUKrtQYKG7duS872gKTyzkII8Pl/aSquDy8TzHohoobxCCo
	 xQsMQ1XkOmimS+WzoJUqu1NCBrEl76nfamCM3Bbyzb+q4fn5CjYHMZP7wJ/iu82x+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W4pUlIuHAbI5G7YJKT46qghV0+lZpRCVD/e5XquANsU=;
	b=di2Ld4Yb0d/RtZhzuSRp3D5SYN+pyYv0g9dmeNRh8QsxSdlAwpHIeHDQDBfPNcOAmvUg
	 AheemGxFSXq5KlDA4Rs0NBQKk86sIljrK2ACkVzgMuVEeRNcJPDdigmZ0YYvnYtHQvB2p
	 5kLITVr+Ac1l39LJxT4wmP4L9Jk4GTVOYfFA7F438wRotJDLaesosc6YGMuB90bBIPdTH
	 158OIf4xHYePHNHbJfPMbbEm+rQieqC9N/rk7GsZyt2l7aZrR8T7HThAFkUBw1ptvu/IJ
	 tARG9WWqK5WiEG59Q1qbL1jlton79q2MJuXIUlE9L0IZYZiRJzx1jNrPB6gA8SRot4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOjHKCa+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46378606A31A;
	Mon, 21 Dec 2026 16:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FOjHKCa+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83D51F000D9;
	Mon, 21 Dec 2026 16:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869483;
	bh=W4pUlIuHAbI5G7YJKT46qghV0+lZpRCVD/e5XquANsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FOjHKCa+QnBEVob1q83Lt2MtJCb34Pw2EdzB/HaRjPCSUE+8bxAqaEbQEGHCYgY28
	 3RcoiKVT+/e5YpRXilsCghnAMEpdWJmbiRMwp9bT1BQtVHjFryUxf67pmkLGPg5m+n
	 d8HX7cawGZxgjnwTCgSAjfHFUHslBH5/xgyWIrPI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 6.18 054/336] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
Date: Mon, 21 Dec 2026 16:49:55 +0100
Message-ID: <20261221155104.581995276@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: H. Nikolaus Schaller <hns@goldelico.com>

commit e2e6bdaa6ae6e78b30c8bbce186cffeb6a6e4d3f upstream.

PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
Correct the pin assignment according to the X2000 programming manual.

Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
Cc: stable@vger.kernel.org
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/pinctrl-ingenic.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -2887,7 +2887,7 @@ static int x2000_ssi1_ce_c_pins[] = { 0x
 static int x2000_ssi1_ce_d_pins[] = { 0x76, };
 static int x2000_ssi1_ce_e_pins[] = { 0x95, };
 static int x2000_mmc0_1bit_pins[] = { 0x71, 0x72, 0x73, };
-static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x75, };
+static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x76, };
 static int x2000_mmc0_8bit_pins[] = { 0x77, 0x78, 0x79, 0x7a, };
 static int x2000_mmc1_1bit_pins[] = { 0x68, 0x69, 0x6a, };
 static int x2000_mmc1_4bit_pins[] = { 0x6b, 0x6c, 0x6d, };


