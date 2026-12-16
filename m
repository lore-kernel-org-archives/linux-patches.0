Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433648;
	b=4b4WjxlpP20QmY0Ekp0olPy0X93Wzsi/c3fTiz6m0kFI3RHrZaav+wgfmbdjf9nQC7Rj
	 hZyxn6tLlQtbKQkZQaMl8o4SKRsXwBXxYABZtXKhUnQ3fEFeldtHg+p2T8MjwJOGvNDTb
	 I/RmJusxwbIZFTvjgox0wPxwh6XDTQ2+uK1tdh5Auwo3VG6Y/MDLHayeFG4UW753jzDh+
	 OervoyX1HwTeuY6vLg9yCGbyeEpj5Z6Iig2Q8GY8HJH6kpfnkzIdhc6ABasyBymPFhCbn
	 5zG3oplD0g+nLPAar6Ov1Sj1qhsOntHvXOlQgY5sElOAFXomZhhqOgSaxOscD2IknzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X4+1x0MEDm5riDv8Msde/Fm/Xj4OydbYTe8qqSBgGi4=;
	b=0YUxhw7+txH2EcXyQI5Yw2L2qLM9YVzmr+rLmYy3yljLbpbk+wjxPO6JsdHwmS4YiApE
	 Q3otKlR3QhX7kxU9wLoO+OHbXmxyxnvwfd2xsm5L5yoFccXenWD/Fc/l20nVu/xuH+n/X
	 PIfIKjISe7HkAC2EztbLrklQAIfYm/241eU2+5uxGOSP9u5V+BUVaur7/n3J0KHILqK6n
	 xlhbvYlh2uyQQwG8dfXGTcTvELy/jvKt8SL1ZVNOF8PkZCBU8q247bXjcKuI8exvirM8P
	 Bq+3xxV1NoCE/GSKsKZZyGyQ/Zbc2zXHGTHGp54vDPANhwehK2veANv3c7ad+9sTWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K5PvCcHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30552606A31D;
	Wed, 16 Dec 2026 15:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K5PvCcHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854901F00936;
	Wed, 16 Dec 2026 15:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433648;
	bh=X4+1x0MEDm5riDv8Msde/Fm/Xj4OydbYTe8qqSBgGi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K5PvCcHKhMOffaO5WwHb9doiDfa4eujxOYrV4qZCwDEIK1WtNQ/TEdLdCGsex3o40
	 /cMAkVy88Plq+vpzrrwdDm2XwGWZECCk83rMT3rVQtEctHjNWnPYNFkpik1XnA1i7Q
	 QeShJ+Veyk+YfXdiqD50tKKNPDx8DWHOl097xazc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0278/1124] ALSA: doc: cs35l56: Point to kernel.org firmware repository
Date: Wed, 16 Dec 2026 15:40:19 +0100
Message-ID: <20261216145349.422913423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

[ Upstream commit 156282337a4bc9083d821fa229e85fcaefae38bb ]

Use the primary mirror of linux-firmware at kernel.org.
No functional change.

Fixes: 088fb4ee17fc ("ALSA: doc: cs35l56: Add information about Cirrus Logic CS35L54/56/57")
Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260914031252.98932-1-marek.vasut+renesas@mailbox.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/sound/codecs/cs35l56.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/codecs/cs35l56.rst b/Documentation/sound/codecs/cs35l56.rst
index b3f8c1c238518..4a246f535d260 100644
--- a/Documentation/sound/codecs/cs35l56.rst
+++ b/Documentation/sound/codecs/cs35l56.rst
@@ -50,7 +50,7 @@ DSP. Firmware files are essential to enable the full capabilities of the
 amplifier.
 
 Firmware is distributed in the linux-firmware repository:
-https://gitlab.com/kernel-firmware/linux-firmware.git
+https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/
 
 On most SoundWire systems the amplifier has a default minimum capability to
 produce audio. However this will be
-- 
2.53.0



