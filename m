Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438745;
	b=Swpzy0L7k2o6NGrEZonAnlXLBpZ2JwPABUZqcjsV7AaFLrWLz397VHst1BP4TvdLQd4m
	 RRbI618A5zLMPpS+xraaYvMKH+ZRwnHjwolIIrJ7D2L5rzPy4DzLoCwrOqMhSgbTGAFHG
	 f5XtB99qavqieyTUJ4BwK8tBChIzTgDhkHSyUsVbYPFs/Vvh4KZ2K4qAnBI2TUR1U1bqO
	 d6HpIblWSU1sV6bZ+7GO2cdoNE0OL0Sn1EpII6jEXUJq2JyJBYz4ylspKMUKw0azidNoh
	 f4KjWq6F3L8tR3VpXnToSxRncReURKxdKeg9f4sYpiBFXzjXfG95TarwZ1mTWbg5nVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Z0hAp87fQbwf7GaVB41hv81xl39S95qAEhAGcnWn5w=;
	b=rlEtg80EHSceoGJ6b1J4oq4/Mi8l203NvM01FlqA34VEfK/MB1Cb0OhqpIS0AXZ43IWn
	 HUaNpSvyZ3lCYDeG/FjGtvUXvJna7qqhM4H2dvn6rzBbsgaREHnDArd7rJuimwBhLK4wk
	 eQMK5rZqY8liFyBqA/47VegB7D1smNGtnvEC700oJddBvEH59AW8UQ2DHbmQt5Wfe7Hd+
	 8/0R5tBd2bQ2Kwanwh1R6vsbBTcBdKomF79lYz3kF0CsTpPwuRnhpJCjhd2zebcIx97V/
	 hpQnnqZ1lUr7MUDDXRmGIohDgOG3/StQ2mE8JJxKavqMo+2dYrR5X/UhLPQxiLg3XZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lVXl7Acc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5710B606A322;
	Wed, 16 Dec 2026 16:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lVXl7Acc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A184F1F00936;
	Wed, 16 Dec 2026 16:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438745;
	bh=8Z0hAp87fQbwf7GaVB41hv81xl39S95qAEhAGcnWn5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lVXl7AccdFuUZqGDh7unGbC5bN96H0Rc2mQzWdF0Qnt4Ala2vvIHSS5iLoPTiBGSW
	 o5qNUi0VYwSMebkKvbnaKLohDuxyTZt2n+KW0nU3ggnRYfy5f619Z9O85WYGWlyg+Y
	 ENlkCHA9mb+z6fpWACLYYaMjIa4KWK59muH/S8P4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nandor Lieszkovszky <spoon3r73@googlemail.com>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 452/986] hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices
Date: Wed, 16 Dec 2026 15:45:11 +0100
Message-ID: <20261216145339.926061689@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 0fa2474dd3d04f31d885c2da82fa5f85ef2bd76c upstream.

Commit b7743c6dbe3a ("hwmon: (aquacomputer_d5next) Check maxcollection
when probing AQUAERO devices") added a check rejecting devices with
hdev->maxcollection < 2 before inspecting hdev->collection[1].type in
aqc_probe().

Aquacomputer Aquaero 5 (0c70:f001) exposes three HID interfaces under
the same product ID: "keyboard/mouse" (3 collections, with
collection[1].type == 1), "System Control" (2 collections, with
collection[1].type == 1), and "aquaero Device", which is the sensor
interface the driver binds to and only presents a single vendor-defined
top-level collection (maxcollection == 1).

Prior to that commit, probing "aquaero Device" worked because the HID
core allocates HID_DEFAULT_NUM_COLLECTIONS (16) zero-filled entries for
hdev->collection, so hdev->collection[1].type read as 0. Rejecting
hdev->maxcollection < 2 causes aqc_probe() to return -ENODEV for
"aquaero Device" and prevents the hwmon device from registering.

Guard the hdev->collection[1].type != 0 check with
hdev->maxcollection > 1 instead of requiring at least two collections,
keeping the array access bounds-safe while allowing single-collection
Aquaero sensor interfaces to probe.

This commit was prepared with assistance from Gemini based on the bug
report and proposed fix.

Fixes: b7743c6dbe3a ("hwmon: (aquacomputer_d5next) Check maxcollection when probing AQUAERO devices")
Cc: stable@vger.kernel.org
Reported-by: Nandor Lieszkovszky <spoon3r73@googlemail.com>
Link: https://lore.kernel.org/linux-hwmon/3b6ce200-ae89-4629-a05b-bcdc503871d3@gmail.com/
Suggested-by: Nandor Lieszkovszky <spoon3r73@googlemail.com>
Tested-by: Aleksa Savic <savicaleksa83@gmail.com> # Aquaero 6
Reviewed-by: Aleksa Savic <savicaleksa83@gmail.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/aquacomputer_d5next.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/aquacomputer_d5next.c
+++ b/drivers/hwmon/aquacomputer_d5next.c
@@ -1598,9 +1598,10 @@ static int aqc_probe(struct hid_device *
 		 *
 		 * The difference between "aquaero Device" and the other two is in the collections
 		 * they present. The two other devices have the type of the second element in
-		 * their respective collections set to 1, while the real device has it set to 0.
+		 * their respective collections set to 1, while the real device either presents
+		 * a single collection or has the type of the second element set to 0.
 		 */
-		if (hdev->maxcollection < 2 || hdev->collection[1].type != 0) {
+		if (hdev->maxcollection > 1 && hdev->collection[1].type != 0) {
 			ret = -ENODEV;
 			goto fail_and_close;
 		}


