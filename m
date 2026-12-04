Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379595;
	b=x7SUGCMXvTv3vzMLMFWz5CLZmZ5ecCp34GuILFY39mghRvH8qyo4ssErT8CrQ7AV8xqV
	 GSGQH632Gs7jd/niU1jtdHNOZhYCCc0IUjou2D170ZJGaFsfSAn+JNCmXcuf4A0nX0a4u
	 /opJqQ3TZTP3d8V9jGRBARBuHFPDXiBDg5ZnGTmJ359g2/FXTFVyuaKvnagGblqn7p5X3
	 b0LkIGNMo+CWOCJsrlMP2qxjQljj/o6b4SZWPdbujmhMeKmgMSbZ69jhLUN510okJzCyv
	 Khx+rbZQq5YZ2xAjnCE0IINBkjBP4LzR1hI7Du76j+dJH4QjkL6rNUSZXq6fLkFkHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oqASUjgz5lEeJHq0yNUTR5sNhMaQw50XzItQ9zcilyU=;
	b=DLw5vpDHVfci7GK3UZBGzRtjFWqazrptwruo8CB2RdIGOmz+wvjkg1uvXJwtFIxewAUG
	 ZSvMUgQ+LRZf0adO877tZN17jGDexH/mU1MT4Pn4bO4eodkcvvU2SywbFW/4cUxw0wqw1
	 YL1mppJ3v2XL9c/5dwOgZ5KaDkKT3PKSmj3yuAQvzZnDc3ZjyMJNXFrHwotrHz8cbkrBp
	 wEGqPaBSM5v2nJwN7HYeHhvARgnwGNDDMw3kiE/K6o1GV2vw/Ng4Q30/3Wwq8HRIxf9ng
	 ElQN90hT1FloDcERVKM3G0JusBXUcG83uLiUI9Vqyp6B48BJ00LUlplLYXbL1+J4S3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXCbObcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1E4606A69C;
	Fri,  4 Dec 2026 10:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XXCbObcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7DDE1F00A26;
	Fri,  4 Dec 2026 10:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379595;
	bh=oqASUjgz5lEeJHq0yNUTR5sNhMaQw50XzItQ9zcilyU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XXCbObcqn6nyQZ8zeoMi667pYNWVU/nSpTb5ltGRwkC7W8HM1txEzD3aqOMuYIGYf
	 QznmwSeAlQ7Yp+tDTR3eEjGwNX24cgWCqpjUY1WwmqgBjo9eQpcrtfZTukH21CNUiC
	 GKrwMFxLqouGXd5c6tAHYzKQvnbed1yW2JL2dnJs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gideon Heinz <gideonheinz02@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0022/1059] Input: destroy force-feedback device on input unregistration
Date: Fri,  4 Dec 2026 18:52:33 +0900
Message-ID: <20261204100644.608405019@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 2ae35f090d029d2d8491b0a7f98a04c5c05d0a44 ]

When an input device is unregistered while userspace holds an open file
descriptor to its event node, input_dev_release() is deferred until the
last file descriptor is closed. Because input_ff_destroy() was only
called from input_dev_release(), force-feedback teardown (ff->destroy
and freeing ff->private) could run after the parent driver had already
unbound, freed its device state, or even been unloaded via rmmod,
causing use-after-free errors or page faults in unmapped module text.

Commit ef166ce08801 ("Input: stop force-feedback timer when
unregistering input devices") added a separate ff->stop callback for
ff-memless, but left ff->destroy invoked from input_dev_release().

Once __input_unregister_device() has disconnected all input handlers
(which flushes effects, closes the device, and marks evdev dead) and
deleted the device from sysfs, nothing accesses dev->ff anymore. Call
input_ff_destroy() directly in __input_unregister_device() so that
ff->destroy() always runs synchronously while the driver and its module
are still active, and remove the now-redundant ff->stop callback. Keep
input_ff_destroy() in input_dev_release() (where it is a no-op once
dev->ff is NULL) to handle input_free_device() on devices that were
never registered.

Fixes: 509ca1a93836 ("Input: implement new force feedback interface")
Reported-by: Gideon Heinz <gideonheinz02@gmail.com>
Closes: https://lore.kernel.org/r/CAPb1+K2BxnfQ7VUQ15td5f9pVhn-ARSM9EjfOU8WuW72o+cvPg@mail.gmail.com
Tested-by: Gideon Heinz <gideonheinz02@gmail.com>
Link: https://patch.msgid.link/2f722967b6db0692d4dd4164aff39b62@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
[ sashal: Dropped the upstream hunks that remove the ff->stop infrastructure (including ml_ff_stop()), since it doesn't exist in this tree, and adjusted context in input.c and ff-core.c. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/ff-core.c | 2 +-
 drivers/input/input.c   | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/ff-core.c b/drivers/input/ff-core.c
index 609a5f01761bd..624f8defa5432 100644
--- a/drivers/input/ff-core.c
+++ b/drivers/input/ff-core.c
@@ -358,7 +358,7 @@ EXPORT_SYMBOL_GPL(input_ff_create);
  *
  * This function is only needed in error path as input core will
  * automatically free force feedback structures when device is
- * destroyed.
+ * unregistered or destroyed.
  */
 void input_ff_destroy(struct input_dev *dev)
 {
diff --git a/drivers/input/input.c b/drivers/input/input.c
index 78be582b5766d..ef029c3c96c58 100644
--- a/drivers/input/input.c
+++ b/drivers/input/input.c
@@ -2304,6 +2304,8 @@ static void __input_unregister_device(struct input_dev *dev)
 	mutex_unlock(&input_mutex);
 
 	device_del(&dev->dev);
+
+	input_ff_destroy(dev);
 }
 
 static void devm_input_device_unregister(struct device *dev, void *res)
-- 
2.53.0



