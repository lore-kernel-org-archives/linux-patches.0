Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381448;
	b=gvTsoU9an66S4AtwOHQ/2nq4IkCImXmpieH+p7ZIgYamIkN/y5QJCyYgY+IyVFHIrIQc
	 EVOunIMJj9YW9X8vzSzfD6E4RUPwtmyQtdTJrrxRsWiLKzk7as9O1KLXyfChhmCL9qRY7
	 b4MxnGv1YBpofGtWmPQ6RUIsDrvra3N224zAIAXTizqWYRlKp3y+LKdommXqaIoSyF2Ld
	 1PqMHZw86zSemU9EPnxkhytJV+oikv6RfDWQYxQZDLAGbv8clhEBpeSme/P9NElsiSGQh
	 Lx1K3qdbL1yVxHRTXp8HChrHhQGv0kpCRhFLdiINbdums3ezUd1AwcOrOZnJ+8U9Avg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WqNMFXQimG0mBmRr25hP+pt8pZTMlLqSgF6Dcs97tbQ=;
	b=lSJ6Rq1vPonva90qo9c7FcL5sdxsOQmgFkA/4c8ONj5Gr2jzpwCT2Y7mv2O0Uiuizbnj
	 heis3VwOZtASSEncsNU7mAe9B7C57eWJjOo4YIYMnvmR52OM3UVDCXiReH0vUptn3kme0
	 bflc30pPyA5LTjVYOrMPSyDSRpqNyXM0H3I6OL1gknH5A7iVHOJvxynaPkLMs3yH8Z5hw
	 q0oZGhzKz+8wb8owofSNtzMDhwP6+lRMdTIZWyjDxzQXC4WhjWJjfUyobR3Mn7PcFT9RZ
	 Rx5aZpAKGBwZb88MnKI3eYsFIxngfdlw9Eemn+Xfu3oMWm54Np82UUpzJwvbu4HYA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GkkE8KYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BA9606A32D;
	Fri,  4 Dec 2026 10:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GkkE8KYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5474E1F000C2;
	Fri,  4 Dec 2026 10:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381447;
	bh=WqNMFXQimG0mBmRr25hP+pt8pZTMlLqSgF6Dcs97tbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GkkE8KYVzKJrvs4B/SUMJf++762bOOsX3KUG/Tp+yrdJ7YD18IRuHeTDo3j44+UCx
	 Sj0ezwDzRZ9UMg2WfzMpzvEviMT8M2M4v1vw1y9F/9vDofNbIM3+NfDeWUGn3ocmC0
	 4DBxOKYt3klCTEmoQeXwa1ekdvXoK1lllqFCM8XM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleg Antonyan <oleg.b.antonyan@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 701/742] ALSA: hda/realtek: Fix headset mic on ASUS Zenbook S 13 UX5304MA
Date: Fri,  4 Dec 2026 19:09:25 +0900
Message-ID: <20261204100653.675985655@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Oleg Antonyan <oleg.b.antonyan@gmail.com>

commit 896ec6bbe7dd2f29aff1a12eb318a6828be1edd8 upstream.

The ASUS Zenbook S 13 UX5304MA (1043:1c33) uses an ALC294 codec with
CS35L41 amplifiers over SPI. Its BIOS leaves pin 0x19 unconfigured, so
the headset mic on the combo jack does not work.

Use ALC294_FIXUP_ASUS_SPI_HEADSET_MIC like the UX3405MA and UX3402VA.
It configures the headset mic pin and chains to
ALC245_FIXUP_CS35L41_SPI_2 to keep the speakers working.

Tested on a UX5304MA: headset mic, internal mic and speakers work.

Fixes: 61cbc08fdb04 ("ALSA: hda/realtek: Add quirks for ASUS 2024 Zenbooks")
Cc: stable@vger.kernel.org
Signed-off-by: Oleg Antonyan <oleg.b.antonyan@gmail.com>
Link: https://patch.msgid.link/20261122-ux5304ma-headset-mic-v1-1-80589ae749a8@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8026,7 +8026,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x1043, 0x1bbd, "ASUS Z550MA", ALC255_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1c03, "ASUS UM3406HA", ALC294_FIXUP_ASUS_I2C_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c23, "Asus X55U", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC245_FIXUP_CS35L41_SPI_2),
+	SND_PCI_QUIRK(0x1043, 0x1c33, "ASUS UX5304MA", ALC294_FIXUP_ASUS_SPI_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1c43, "ASUS UX8406MA", ALC245_FIXUP_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x1c62, "ASUS GU603", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x1c63, "ASUS GU605M", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),


