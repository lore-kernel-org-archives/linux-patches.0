Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379862;
	b=oX0WLGsZ4Z6qWhuWtrnw6HTW2KrObnId79M8jTb5qCxrlIDi7E/Js0LATKdAApP8jPf8
	 WMHCNiSeVNVdVqfKj7zYPn7r/pXiB8CkpKXNKyDS8l/gLmaIQ7awWqbq/faZcpoKOjduf
	 1es3vGCLwuja/DaWWYyQ5gc99chf1LNzLwF10ftmveIrS8upz4q/3ojWDMlZ24TizdRLZ
	 MxmspMrdzox9N50p5Ev/7JjuvBwLnyf9Rv/2fnKVTzla2I5WoGbwGYhm90Vtt+RqJyXaG
	 4B3qI+rkk+wDH7xbXjMh/YeF7XZO/KtbWEJCo9dA2TasHR4q+sBNyn2+QaOSs7dkrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UeG2VjS5IRcc0PEr8L6QuC8TZbxjv2eJ+Nl41Bc+GeU=;
	b=EVqE6Ch+FUaU7gNuujFA6RbAe8syRO18inb2yHCXy3dc0qgWjEu9qdJIYV5flB28qv9r
	 i/6OzBwA2ZqGGMkj7V5GxmVS/CgehsIoYZiTlyxMlS2dI4WgLdMfId0pq0kGXx7yulPuZ
	 b5gaNhgHZU549TCU5s0CBuYK1PUo1kax32yK5/2vr0Rr616JwpyRe8M37c5K5cCrJt5JR
	 glrXgjh549qbGgK7IKfBta3lXnbPLyEFUZYdbGrJ4TGuSWImYOttMW/ntT57DzijZPjxu
	 3DN3PbrmTzSx4CENsYxby4AOHR8tLoOgXZBbwO2UCwSMPCKtn5mJ4wJgOkbiQtgEQqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+TDd076;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDDC606A322;
	Fri,  4 Dec 2026 10:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+TDd076
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5071F000CE;
	Fri,  4 Dec 2026 10:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379862;
	bh=UeG2VjS5IRcc0PEr8L6QuC8TZbxjv2eJ+Nl41Bc+GeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+TDd076ec5MX9K/zP/1/wtf3YPyieZdeole4lRw1NF3Ror2QUmMqxXdFZFCTuZHB
	 Dcw2AqIM3fPuQfIdITonC2FNw8/+9FdMZe+1mJkqULohgX6MhWmYXcTPpGrGlgKbfz
	 0efZ1Os10i6vrSugj5vftaLxk+0xyMsKUiEFhkyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 061/703] gpio: keep the chip reference when deferred setup fails
Date: Fri,  4 Dec 2026 18:59:20 +0900
Message-ID: <20261204100629.303718526@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

[ Upstream commit 7e899fe007d2ffc753e6aa5bc8f2ae0a802b9e07 ]

gpiochip_setup_devs() runs once gpiolib has been initialized and
finishes the registration of the chips that were added before that.
When the registration of such a chip fails, the function drops the
reference taken in gpiochip_add_data_with_key() with
gpio_device_put(), and only then logs the error through &gdev->dev.

For these chips that reference is the last one, so gpiodev_release()
frees gdev: the dev_err() dereferences freed memory, and the chip is
still linked in gpio_devices, so the next lookup walks into the freed
object as well.  Here the registration cannot be undone the way
gpiochip_add_data_with_key() does it, as the driver already got success
from gpiochip_add_data() and will call gpiochip_remove(), which unlinks
the chip and drops the reference.

Keep the reference and only report the failure.

Fixes: 16fdabe143fc ("gpio: Fix resource leaks on errors in gpiochip_add_data_with_key()")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261104025345.1527526-1-vulab@iscas.ac.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted the gpiochip_setup_dev() prototype and its call site to take struct gpio_device *gdev instead of struct gpio_chip *gc, since this tree has no per-chip gc lookup in that loop. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index a41219961778d..e126218751eb2 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -884,7 +884,8 @@ static const struct device_type gpio_dev_type = {
 
 /*
  * An initial reference count has been held in gpiochip_add_data_with_key().
- * The caller should drop the reference via gpio_device_put() on errors.
+ * A caller that tears the chip down on errors must drop the reference via
+ * gpio_device_put().
  */
 static int gpiochip_setup_dev(struct gpio_device *gdev)
 {
@@ -955,12 +956,16 @@ static void gpiochip_setup_devs(void)
 
 	list_for_each_entry_srcu(gdev, &gpio_devices, list,
 				 srcu_read_lock_held(&gpio_devices_srcu)) {
+		/*
+		 * The reference taken in gpiochip_add_data_with_key() is
+		 * dropped by gpiochip_remove(): this chip is still registered
+		 * and its driver has not been told about the failure, so the
+		 * reference must be kept here.
+		 */
 		ret = gpiochip_setup_dev(gdev);
-		if (ret) {
-			gpio_device_put(gdev);
+		if (ret)
 			dev_err(&gdev->dev,
 				"Failed to initialize gpio device (%d)\n", ret);
-		}
 	}
 }
 
-- 
2.53.0



