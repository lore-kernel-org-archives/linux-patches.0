Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868536;
	b=MNzlLlG4mMs9bmJaqSCYLg7YcjuCejV7/Rwkmfxx5SUjgR/R7F8Upw22GO8zARLy2y/8
	 SmvNsWbsIICtzHAHLZ61OXfkrXwRIQgnvovX+QBA7nkmUHvve+dM5oOzS0UXCY7ojLhUA
	 SstClztZMUswn1dfcYQ/79FoZ7whsD9wIFNIeBR9qC2dNGZMkv3HxEQFRJwenpdE0WNSa
	 XzOT4nDL5BENphQYBWj4l4LDavS8A2iAtR1o9BbysPcp9azJZs7HQhr7r+K4hys4yB08Y
	 5XwfHj/vY1JTJVVCK1iEwYFjUAbijIKUuhCJ4jgfhLlPI9+PA61NvOeHsRNCEMVScAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eGHMAmXuwcwRpZFYbkwI2a/FlqdeouDqIsWU8vH78HI=;
	b=x0N2qfZn/2XhxH2evBSlF/edcahmwTvOgRz3VCO4OgU0IYl9G83JpQKBuV++x9IqfNd6
	 CgTCl89vSFjNgsB0H97bSSKMHuIR2YNf/kSW9yTM4LdQbarX490kCoWwAfM+46wVLGR77
	 gTavbBXEx/lVx9PWBmUYqxlLlazIPcHrsO4A6iiazlOWEXkMGnTlUtV/fV9CYzayOTbWh
	 yvhCvrHFHnZi85TFaOslLsHXkI+LA70Y42+YPC94hIPV4pmxuwDG+NziNvXep7m2LedbY
	 0XVINFvGvtJUxQnUELYsqpICl7waPJGcCFbE9jp5OlqyyiWdSDQ46BDMLCzgjX9L/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qZTMKr17;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65739606A31A;
	Mon, 21 Dec 2026 15:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qZTMKr17
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92FF1F000D9;
	Mon, 21 Dec 2026 15:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868536;
	bh=eGHMAmXuwcwRpZFYbkwI2a/FlqdeouDqIsWU8vH78HI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qZTMKr17KYz7m8vmBq5bzsbQcoSVbgGAa1R5Gza0eX+MqR6d11hnv1a3hH7l65N7M
	 Aj5ECgLpL+48VvJI7DUXtc54rHoZoJ3n4oZyFkR4su0pYarbZ+oaVRqt4Yj3SBcCIu
	 TNhN3H+Zkl4iZEJp0O2za942RSFhNtr7sxjA4Hsw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Guo Zihao <guozh23@xiaopeng.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 037/359] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Mon, 21 Dec 2026 16:48:57 +0100
Message-ID: <20261221155106.875853914@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Guo Zihao <guozh23@xiaopeng.com>

commit 1538059fcfef8b81de9595a6171172b83b818ffa upstream.

grgpio_probe() reads the irqmap property and checks its length against the
lines of the chip:

	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
	if (irqmap) {
		if (size < gc->ngpio) {

size is the length of the property in bytes, while ngpio counts entries,
and each entry is 32 bit wide.  A property that holds at least one byte
per line but fewer than four passes the check, and the loop that follows
reads irqmap[i] for every line, past the end of the property.  The values
read this way are used as interrupt indices.

Compare the property length against the size the entries occupy.

A userspace copy of the probe, given an eight-byte irqmap property for a
chip with eight lines, is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 8-byte region

Fixes: 08ffb2229faf ("gpio: grgpio: Add irq support")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
Link: https://patch.msgid.link/20261215121136.1731486-1-guozh23@xiaopeng.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-grgpio.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -387,12 +387,11 @@ static int grgpio_probe(struct platform_
 	 */
 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
 	if (irqmap) {
-		if (size < gc->ngpio) {
-			dev_err(dev,
-				"irqmap shorter than ngpio (%d < %d)\n",
-				size, gc->ngpio);
-			return -EINVAL;
-		}
+		if (size < gc->ngpio * (int)sizeof(*irqmap))
+			return dev_err_probe(dev, -EINVAL,
+					     "irqmap shorter than ngpio (%d < %d)\n",
+					     size,
+					     gc->ngpio * (int)sizeof(*irqmap));
 
 		priv->domain = irq_domain_create_linear(dev_fwnode(&ofdev->dev), gc->ngpio,
 							&grgpio_irq_domain_ops, priv);


