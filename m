Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443375;
	b=VDi37nOVayNqOwG6IImm1FkXIble7UfUsuQXW4f9s9tEIcrrDBQPbFLGDXXggjfrjDr4
	 hD8HTuXDnozURkJlYofXWEUi9v8xB9hi4eSvNjDjGT/W0FbwEmGlnzAiH9TbHkuF5LuZL
	 Z8CaD6DNK4VKdgChdzIGGkeI4bAGYf+B9+oq0z1fxQwxJE5ONfMKcMqFLYnmOdMED+gj2
	 YV3nfNG2VLjZBgu0kXBZqay+HKdV9Ob/sPbryXkB6CN1ho+4cU9bu7TMSAAGqC5ON4vMd
	 tUEihSGc/9LAe/8v/u3yBoAYE4FOilFCajUkQYtknLpK1taGsBiInZ+yYk9APfXLjVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2kPiuZwJtirGSEzW4LhySWT5hYGp7Y/bfU7rznnE2tA=;
	b=qcKiE7JbQX2sr3X2qWY8YeU4GnL42kU/HIgqkujnukByqHUBKkD226ofsRXuhNb0hA65
	 VWZQAD8mRMVu3HpaVwYfsOg43XLNRBzY9V7V6zk5SfvD1dQAEYddCM4PlnvPzkPmfvtcg
	 cpeAbWX+7oCYeD7DxomtjkouB5Zph82FUBKvo9GGYXBXt3iz9tZKp4a//r3OUNWowpdBm
	 Vh8Drfy1EjpHejnrCs1+Jv//4L2OkBcSR5+QHnti6VB6lr0Zgw731bXf/zvmZk9jxLQVu
	 TyR2KpHI8zQUpCTdGiCobTXl9v7MzZiTN/kayJg6UPEbrcLvbZ5vmDdCBnuktCm+akQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z4iknIOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3068606A321;
	Wed, 16 Dec 2026 17:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z4iknIOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471001F01562;
	Wed, 16 Dec 2026 17:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443374;
	bh=2kPiuZwJtirGSEzW4LhySWT5hYGp7Y/bfU7rznnE2tA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z4iknIOrEgb+kO2i6kClGgnjXzC53w55eOBX5e0H4kmev0YRLrWz7WxHlwf/ljP6V
	 HPghUE5lkoJqqqiogG6VD16w4zqM5PaY0weIQzb46fyexr5b0mC+3idy7fhDTlJafw
	 bPKrdmgE/Va53h5HSj4Muh6tk0LPUdv6HVvJDIs8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nandor Lieszkovszky <spoon3r73@googlemail.com>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 324/631] hwmon: (aquacomputer_d5next) Fix collection check for Aquaero devices
Date: Wed, 16 Dec 2026 15:48:20 +0100
Message-ID: <20261216145302.722920802@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -1554,9 +1554,10 @@ static int aqc_probe(struct hid_device *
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


