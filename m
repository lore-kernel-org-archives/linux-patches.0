Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433479;
	b=RWgPcNo169ZP+rQV/YpbQVhyWL3H5+j1zKVzyUNIkJJRF8kTU2m7U4VZlcZIyAv8F3y6
	 MPRLszf4Z34eCb+oOiWIEeuNF3pp3BIGzQiMRJ6/Z6D4/r2+tNYjU9mcXY0bT9t11gg+B
	 UQm+IJsYgrIVwFwS3EC1vaO8P0NPcy7HOt/x9Px2Sg0c1sjxB4p7kndve2SkhMxzZwSXm
	 weAK2f/Dfc/O8tIXLLwWhRbpJBrAcg7EjUUHJoS0L+I6sWCKCJNX+JihWpCxPF5MwjNZs
	 LjTQ75h/XuMXOhqea0C6Es9aPKa1wlO++aIOjVWKTW9r3TdufU61Ldk6qZWlnd1MqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5/ZZeoyGTcCfv3TSl83Dr0Rgf/h8REhAw/hKqd+C2Fw=;
	b=feinrBeSnlPf7NMxqo0dK51aNNnyJ8RZfLbBS1mok6GJLGCfLrzbouxjnPfvA8enZxAZ
	 WOzV1KeZ6YgszWB+NbUWfviBRtD+2uFinYzQDtCRSF0pm1zQX5v+kY8Dxe2vAByGZM2FZ
	 Cd1cy6Pgu04lYqFAujFduSOQRgjwhvHJbpNNOuTCrqm3jjvk/pmfdSFZK8fqmBnpdGaHw
	 QddlVNJ5mbQ+LeEeHO87BmmVBW9OybMaAVTOf+fki4eDEyrbQMuzg4gr94LFuLTc7zZdg
	 P6cr9miHk8WK6VFeVLbs0sqDHg7rjvzomODa2fTHQA2Jqg5Bb/97xV9DmiEHj6aAiJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gk++IOQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF99C606A31D;
	Wed, 16 Dec 2026 15:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gk++IOQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8AF1F00936;
	Wed, 16 Dec 2026 15:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433479;
	bh=5/ZZeoyGTcCfv3TSl83Dr0Rgf/h8REhAw/hKqd+C2Fw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gk++IOQEr2pyBRhBXLikJOQ9tJZwlbSeLd1uJ0jIvS1EUJBP65gXnwt1SjjQqiWVO
	 5GqS11WMhEVfDsYl4zRVaM0NVS40BKkZ0k6oaOTPEAcv6w3gyes4KPJ+AagGhz6ymj
	 YVld/u86KMAXIqvVMyUJSSAxB6uMaO140r55kwlM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Baek Kyu, Kim" <pocj8ur4in@gmail.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0219/1124] pinctrl: realtek: Write the encoded slew rate value
Date: Wed, 16 Dec 2026 15:39:20 +0100
Message-ID: <20261216145347.997308901@linuxfoundation.org>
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

From: Baek Kyu, Kim <pocj8ur4in@gmail.com>

[ Upstream commit ff00e5c03e7efe88f7a50a8673b14e8f0d4b45bb ]

rtd_pconf_parse_conf() maps slew-rate arguments 1, 10, 20 and 30 to the
two-bit field values 0, 1, 2 and 3. However, it shifts the original
argument into the register value instead of using the computed encoding.
After masking, these arguments write 1, 2, 0 and 2 respectively. In
particular, the distinct 10 and 30 settings write the same field value.

Use set_val when constructing the register value so that both individual
pin and group configuration apply the existing conversion. Leave argument
validation, field offsets, masks and regmap error handling unchanged.

Fixes: dcc9334435b0 ("pinctrl: realtek: add support for slew rate, input voltage and high VIL")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
Reviewed-by: Yu-Chun Lin <eleanor.lin@realtek.com>
Tested-by: Yu-Chun Lin <eleanor.lin@realtek.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/realtek/pinctrl-rtd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/realtek/pinctrl-rtd.c b/drivers/pinctrl/realtek/pinctrl-rtd.c
index 60222339726b4..656c281c557ac 100644
--- a/drivers/pinctrl/realtek/pinctrl-rtd.c
+++ b/drivers/pinctrl/realtek/pinctrl-rtd.c
@@ -438,7 +438,7 @@ static int rtd_pconf_parse_conf(struct rtd_pinctrl *data,
 		sr_off = config_desc->base_bit + config_desc->slew_rate_offset;
 		reg_off = config_desc->reg_offset;
 		mask = 0x3 << sr_off;
-		val = arg << sr_off;
+		val = set_val << sr_off;
 		break;
 
 	case PIN_CONFIG_INPUT_VOLTAGE_UV:
-- 
2.53.0



