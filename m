Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869372;
	b=vbYfB1sMqrnRFXOPdKg0fNmdlqDtTKxFfjC/8trKowjEjgSrrrSsL/YjDTVTt6Vrdkpc
	 msKUSoNjKME2ULnE+dRScJZ7AmGtaiu3GuhgaUankcnNYwGKsIOw38rQJcGvyrK7SBl1u
	 YNb6NLDYOcvBlqJaBWO65vRuyR+BczhBtVpYlESB0gGk1oflVubQQIB0LWRBhC3PJBPP/
	 +Y4RLa2U3sXITSh9vvjJIFiRLSCONhmFaA9Yf/grsnJ3JP8NrEG0vxpc5PNbwE0OmyRR7
	 9mzoGaHNTYTBbznLwvGHIbtyIV3gRVroEngVtKvFDeZq1MUURQr+W8CcgGogUTcqnXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yrFG1D6sJTFaqkcoPssCPYZ0jk4XOhnhxQ4jVoY15aw=;
	b=Dl3tC0Zr/f3WfKo0301zUEl8pxr6uUm2e1mhC4ujdJYc35is9dYK4Yl9LL6QxMnUEaJC
	 bEidaHOL2GAsVfkM0bEo5q9Kq9hYOgC08vNlrgtjgtza+81ZBzSGZu01TxlDAvFQAFzIl
	 J5LmAW2gSZpsXqJPeb51TJrDMqNnZDgQZ1lOO7iTnkinjASbLHe84Oz/cnXCJZC4EDLBg
	 5FPyPTTJoSzZyEP/Ksk19LI98+D978rBXLeXNxXmzhPNXjxOGOSYW4zsZyfOF3mk63crq
	 1tsZ0qj3HZ9WCwyzObdoZD2VNBXlU2KYAoNU1vAnQHpu7BjSEY4aEcqhyDLc3xx28KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A7bEampm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE1E606A31A;
	Mon, 21 Dec 2026 16:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A7bEampm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0711F000D9;
	Mon, 21 Dec 2026 16:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869372;
	bh=yrFG1D6sJTFaqkcoPssCPYZ0jk4XOhnhxQ4jVoY15aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A7bEampmp0Qd0DQcECIrXe54+oVL4gVagFOiDI0L6eV9wYuQ6SX4IV0PgOWM1nweJ
	 elqoy1I1dlvJhG7PY5hQTu4izjfkTa5n+XBdtmP9VscT0R5ujHGYKt5eqH3YMOfHBU
	 qdp20sjL9Tg+2QyJdm5BXGf4ywuNsn5qXUj6qXQw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avishek Sen <x0rzavi@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 011/336] ALSA: hda/realtek: Add mute LED quirk for HP Laptop 15s-gr0xxx
Date: Mon, 21 Dec 2026 16:49:12 +0100
Message-ID: <20261221155103.580654840@linuxfoundation.org>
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

From: Avishek Sen <x0rzavi@gmail.com>

commit ff25daf0864e596581ac43a46549d66e7314e690 upstream.

The mute LED on HP Laptop 15s-gr0xxx (SSID 103c:87d1, ALC236 codec)
does not work. It is driven by bit 0 of COEF 0x07, like on other HP
15s models, so apply ALC236_FIXUP_HP_MUTE_LED_COEFBIT2.

Confirmed on an HP 15s-gr0009au by toggling the COEF bit with
hda-verb, then tested with the quirk applied on the same machine.

Signed-off-by: Avishek Sen <x0rzavi@gmail.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261212190157.14579-1-x0rzavi@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    1 +
 1 file changed, 1 insertion(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -6968,6 +6968,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87d1, "HP Laptop 15s-gr0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87df, "HP ProBook 430 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87e5, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),


