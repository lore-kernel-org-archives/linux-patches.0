Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385743;
	b=Fmqa75ndvPsUXfR53JpFtD0NtWEWLs6b42w3+okfhzx8vHjdOKQxYv9n1G+jer0pcMLk
	 GHh4F1Afx2j1d8bcL1Pm/I9QrFejqm4oNXGc4aN0OOoF+VShFSTyKwrI1aVH1dYvqueDh
	 vW3KqyV86KJXwcLTC7ZLCy7FqtOZlZ2ZYQipR9ChbLh6GFX3kc8RKVQrGNuc6qHLVBqMR
	 LT2geHo+Ndiu3cfvaGQ5JwY/iz7xK8WITraqTXtJ/qDpxcS0O9TvVt3IlV4CcAs+aobWh
	 +DI1UZaFabz7z08OysxHAnpX+4g12z6PcoEWycu4LliIRSCvq7IeFXY63Ig7amgjYKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLvoKgjaP/H3vOLKrBNbui2Nc2rEiiDIb9avVAE1C1o=;
	b=FKbeJjNNa/piRXGaMRgUo4cDArbhV+IUG0yiBRfQ4so+jv90wCUpZD5IINoRZHAqP0JW
	 XyLbbNoFyFHEpttaOCCM6wp8TL+c3J0VdxF/NZafxhXKb5EvV8fM+zOVEfRWHKZ5+0h/g
	 NrTRN9logdkaqaJd7wtiHlVagirxlKoCxhNQgpVApPtqaHKbDvlKfgXTFvr9UakdS5/Wy
	 3Fy9meCzJs/2jd8/+qE01Jln82ecCnFju0KIb82u68nKIXfkL2feGCm/5QdhorST4b/wv
	 ecKIFWECuCN0tp8srr+IBvTAjIMKKPSa9Vj3L5bzwIdW9LgKisCw09yIJyNPvrCDZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s9k9+Ool;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA725606A322;
	Fri,  4 Dec 2026 12:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s9k9+Ool
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381A71F000CE;
	Fri,  4 Dec 2026 12:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385743;
	bh=pLvoKgjaP/H3vOLKrBNbui2Nc2rEiiDIb9avVAE1C1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s9k9+OolN09my/ViJQeJ9c6TppsE+NTBns6NIHEi7Byus5UDpTuJ5923jH779BrqJ
	 Oy9Jj3NGjoBH3CjJJg0Swpd0Z2eSVaFL0TTQGDeDdmyNRx8a3kitzSEI4PyQIIMgXG
	 tX6tyDSaMzsM+GIewiGSU5/FzCDa3ac9zSy3U0v4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Kukjin Kim <kgene.kim@samsung.com>,
	Thomas Abraham <thomas.abraham@linaro.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 0636/1167] serial: samsung: put the previous baud clock
Date: Fri,  4 Dec 2026 19:01:03 +0900
Message-ID: <20261204100718.624483922@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit eedf2cf3505c1562a2fb24f8b997056f023d242b upstream.

s3c24xx_serial_getclk() returns the best baud clock with the reference
which clk_get() has taken.  s3c24xx_serial_set_termios() stores it in
ourport->baudclk and disables the clock which was there before, but does
not put it.

clk_get() hands out a new handle on every call, so the new clock never
equals the old one, and every call of ->set_termios() leaks a handle: a
struct clk and a copy of the connection name.  Whoever has the port open
can repeat that at will with tcsetattr().

Put the old clock when it is replaced, and the new one in case it is not
stored.

Fixes: 5f5a7a5578c5 ("serial: samsung: switch to clkdev based clock lookup")
Cc: stable <stable@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Kukjin Kim <kgene.kim@samsung.com>
Cc: Thomas Abraham <thomas.abraham@linaro.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/20261027-tty-llm-v1-22-99b0202ae546@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/samsung_tty.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1561,11 +1561,14 @@ static void s3c24xx_serial_set_termios(s
 
 		if (!IS_ERR(ourport->baudclk)) {
 			clk_disable_unprepare(ourport->baudclk);
+			clk_put(ourport->baudclk);
 			ourport->baudclk = ERR_PTR(-EINVAL);
 		}
 
 		ourport->baudclk = clk;
 		ourport->baudclk_rate = clk ? clk_get_rate(clk) : 0;
+	} else {
+		clk_put(clk);
 	}
 
 	if (ourport->info->has_divslot) {


