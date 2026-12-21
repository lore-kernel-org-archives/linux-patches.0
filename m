Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869675;
	b=JrZ6eCzPgROzexumQ903Bl6o1Bgbv/kNOyZUX+e6/JXrapkOkVk8nbtimt+pMDkwL4Ng
	 0mkriitaWm2SimJ4iB754IenhxctEr0+m+aaki09340dYGEXy3Ur0I7GQGN5uXw2sLfO3
	 Xvowmal+Cw9uSOAW1jnPeaIb7fG3hA4AjCS4LriHt0Goj2SdlWrDmhqxHQ7bcifVV0FM5
	 aUSvVd7y+JJGZx58YRyjJpXYxgqECqRmd8BAmYMHhc9As7ScFBIbDiNUXLQpRR4z/G9Mc
	 MVowmo/Om4qa8wE5sbj++JKdqmRFTe0ljWD6h+R5w35M+9cWrvP/srvJOTYCyxZJNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zr3B8jWDgow8lc9tNWAM+OpzcgDjrcOCecOyrfve570=;
	b=gTayrbFO43h9RN4KrG/ZVOdTBTjMXU1OWNbuj7V6cGRLGyl3DWF25q97xqpUoVklgkrd
	 Hg5NJD4l66lLPqTLHjssRuxktXbCpo08mfI1ikyJ6ArkQQBKhhnfrJVZb4ApAwzSMd1yV
	 peNpDfEkmvhyHavfvcYT0vjP996WVmKPwoC0olHlEhy/YoiQBOUS/Ti9ZflvRljg8m6fN
	 aOOwPT2MJZZciENTQENUnGZid2KFnX7DXXCc1QIUGOBvkxAUlRo/4xzQjVcqXqnMYsuRF
	 MHbJzhMMSeoIPvfFTOGS83RubCqV587fJt1e6BzVpmXmABwpjN04b46SsIn6k1Jhfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l4yKd2QM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C880606A31A;
	Mon, 21 Dec 2026 16:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l4yKd2QM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEA641F000D9;
	Mon, 21 Dec 2026 16:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869675;
	bh=zr3B8jWDgow8lc9tNWAM+OpzcgDjrcOCecOyrfve570=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l4yKd2QMxJLCGX1JdnAC35w2UjFIKGJChSOFrEauki8sk5HHI5ibCa7Puwrsn1/Iw
	 zHmPF7dr3S1H0TFQqoUIpNY42jPOxwGsu26YV9XA1aEaXi6G5z0M9KEFR/gwMfkoky
	 UlFSWrZyxVAKIKYBM/K+D1qcN+uNmAaC+4iEqDmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sanman Pradhan <psanman@juniper.net>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 6.18 076/336] i2c: muxes: pca954x: free parent IRQ before dismantling IRQ domain
Date: Mon, 21 Dec 2026 16:50:17 +0100
Message-ID: <20261221155105.096959213@linuxfoundation.org>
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

From: Sanman Pradhan <psanman@juniper.net>

commit d4f750317ec2bee784c3ee64f598883b737ba622 upstream.

When the chip has an interrupt, the parent IRQ threaded handler reads the
mux status register and dispatches nested child IRQs via
handle_nested_irq(irq_find_mapping(data->irq, ...)).  The parent IRQ is
requested with devm_request_threaded_irq(), so without an explicit free
it is only released after pca954x_remove() returns, i.e. after the IRQ
domain has already been removed in pca954x_cleanup().  A parent interrupt
arriving in that window would look up a mapping in a domain that no
longer exists.

Track whether the parent IRQ was requested and free it in
pca954x_cleanup() before the IRQ domain is torn down.  The parent IRQ is
requested with IRQF_SHARED, so free it only after the child adapters have
been removed: this lets the child drivers quiesce their own interrupt
sources first and avoids leaving the shared line asserted with no handler
while children still exist.  This keeps the ordering as: remove child
adapters, free the parent IRQ, dispose the child mappings and remove the
domain, then disable the regulator.

The flag also keeps the probe error-unwind path correct, since
pca954x_cleanup() is reused there and the parent IRQ may not have been
requested yet.

Fixes: f2114795f721 ("i2c: mux: pca954x: Add interrupt controller support")
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Cc: <stable@vger.kernel.org> # v4.11+
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20260903234410.1896930-3-sanman.pradhan@hpe.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/muxes/i2c-mux-pca954x.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -116,6 +116,7 @@ struct pca954x {
 	struct irq_domain *irq;
 	unsigned int irq_mask;
 	raw_spinlock_t lock;
+	bool irq_requested;
 	struct regulator *supply;
 
 	struct gpio_desc *reset_gpio;
@@ -468,6 +469,11 @@ static void pca954x_cleanup(struct i2c_m
 
 	i2c_mux_del_adapters(muxc);
 
+	if (data->irq_requested) {
+		devm_free_irq(&data->client->dev, data->client->irq, data);
+		data->irq_requested = false;
+	}
+
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
 			irq = irq_find_mapping(data->irq, c);
@@ -656,6 +662,7 @@ static int pca954x_probe(struct i2c_clie
 						"pca954x", data);
 		if (ret)
 			goto fail_cleanup;
+		data->irq_requested = true;
 	}
 
 	/*


