Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439774;
	b=q6jCkWu0WPcAoN6P1ijh/CfeCZvpcKe4SHi/oJZsog3c9EYgaWma+v6GqyBS+H8Qdq/d
	 hzV99AOa9ShHKfZeVeQmKNm7OY6/utioUqsEOeKwVXG6OqyDNTj9ITZXtemf9fglvuZbY
	 e0WhfyRdUXXhv2c4sVcPm51GPGSnjgtLjAWT3tZUXF2hl7X/ETgM5sv2UwDq3FGOIoY56
	 cDUr3/q9h/atfhIBik8Q69fMX8tzCWJ7w3XKX2IqCG+uN01dUH6UXpSyMoBhKfqikVNda
	 ABs+t9d7tsTTUSeetxzYctbTal/aOYYn9AD456cqj+6jQ3jM8Am6RUdKSds5GEbTkFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hy/xg3VIVxl+tDl+qybcE4U8FPu9ZcwoE39AOd9esIg=;
	b=qvfi92Yvs6bfR9MJLo6wRdc9B7r4bnS0hKUvWcKyjWWHN76B3HniMCTzEXiE67ZUFYqA
	 YELLchJSF68TNlIR3sJHVmG1iGkN90SVPNuvCV59BjYCowxN1xFoJuezs4q85eX9sXpac
	 Wn6jDJb/AybSB4Jxm+YZe2wL8CMAsuP+dZnZEMf78Zj7vaAz1zE7KqlDf6xDsFfi5kiw6
	 Ol18T1lHTiCA9WcdRGwZ01d8vGTNUT0NOalkGXvRpZbIvPC6JLARr+RFMybRu5K5OOTIy
	 Nnz+/6dJ9K/mgRhpLPwE5SYv+UKFv6Wfj8caa5sW1YFM1WVAWSsELqYK060EtlhDKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WELgXJRW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B9D606A331;
	Wed, 16 Dec 2026 16:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WELgXJRW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58F01F0156A;
	Wed, 16 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439774;
	bh=Hy/xg3VIVxl+tDl+qybcE4U8FPu9ZcwoE39AOd9esIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WELgXJRWPjGWgLsrrNaT63LdaXUIrjyORzasfxa6brYoTXhoH/NCtFaH48M4CM+Dk
	 WXQ/3BFFPQsDsnfvPsXhnYVgh/oF35cZd/b/NYdAi3YMpfa6hEd1fYdDwNUOl0cqQe
	 eQasXMhYBZTa6zSXtXgJ2hMCpW11yurr2eDccXS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.18 799/986] nvmem: layouts: onie-tlv: check both field header and value bounds
Date: Wed, 16 Dec 2026 15:50:58 +0100
Message-ID: <20261216145348.069413766@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

commit 9ebb9064ed8d9532e0f47d2799e6b89c7f2874d7 upstream.

The table CRC does not validate individual field lengths. The field
iterator can read a two-byte header when only one byte remains. Its
value length check also counts the header as available space and can
publish a cell extending beyond the table.

Check the remaining space before reading the header and exclude the
header from the space available for the value. Stop at the first
truncated field, keeping any complete cells already registered.

Fixes: d3c0d12f6474 ("nvmem: layouts: onie-tlv: Add new layout driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/layouts/onie-tlv.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/nvmem/layouts/onie-tlv.c
+++ b/drivers/nvmem/layouts/onie-tlv.c
@@ -110,8 +110,15 @@ static int onie_tlv_add_cells(struct dev
 		return -ENOENT;
 
 	while (offset < data_len) {
+		size_t remaining = data_len - offset;
+
+		if (remaining < sizeof(tlv)) {
+			dev_err(dev, "Truncated field header at 0x%x\n", hdr_len + offset);
+			break;
+		}
+
 		memcpy(&tlv, data + offset, sizeof(tlv));
-		if (offset + tlv.len >= data_len) {
+		if (tlv.len > remaining - sizeof(tlv)) {
 			dev_err(dev, "Out of bounds field (0x%x bytes at 0x%x)\n",
 				tlv.len, hdr_len + offset);
 			break;


