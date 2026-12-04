Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382404;
	b=1XZ1m1d+uDcRy8+qeLnKaa35OaKerhzV6adaCDi/j0r8vU9l0SMj2EaMWSu/Rq5ekjCw
	 Tn+gj94RaRz6jFt1zDwIFd8yaqGTgDAQxCRhV6ynU2Ubwu0R1S7DpTen+ecuxC5qMyUjc
	 gzA2m7MiD4AcLHZNIgCVH9X0/o6BF1i6YctwBUPr+sUTeq0nns1ifLtJeOGmpnKJ7mlCS
	 /pBytT96Z1nZJDOAVYpnNDhi7VBhgyfSbCmkufHMheKeNmUnDuSpygnZ9gMOa/kI2d4R5
	 238Uwd5aypldObRT13qLwvNXLYedGGeB78VCT1ldmTccPU2VIJyEYDqyGCR0mLwHdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mi+w84r5JvfeeyyjNMuEExJRFr9LiJeS0dtoZw5E6hA=;
	b=a1dIyhYBM7oEtor8cLMhNz0uxjjFWGTL61OAxI7NRNWpqBFWvzOcBp73Ws3NPpF6C+AW
	 nLgzqL97GRPCpMlJ+EegYTNwChaEvQIN/JK9vqbUbafZn31mOYMt9vc2rHylKfg6A6x4i
	 LpR74/vUOaQ7Of4ODqRDfEKjwaCt7NJ2JrLWrNnq7fheY7ABaINRBOfcdOZtPjH1IYPwc
	 r77g2BL3FEblKmAaQm5PRIkOyZmGl6oKHZIajGYQ+7H3N2M/1dq2QdFz8CAzgN/OZIRHo
	 kqgEnBZGwiwLhbqjNsJ6UUe4vvVgadWCuUlaqRw42Z86G5UjWOhr2E/mZZmBhNMStBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YqWwEI/k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF68C606A322;
	Fri,  4 Dec 2026 11:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YqWwEI/k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B251F000C2;
	Fri,  4 Dec 2026 11:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382404;
	bh=mi+w84r5JvfeeyyjNMuEExJRFr9LiJeS0dtoZw5E6hA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YqWwEI/kMVP5zmS3PG5i0YCjNuYWGDMnVek2jEPl9eQNNzMCuTty2MDYuhCEnaKac
	 TKIjXrcQ0b0BwiVhVfUfKwS1J29PxFns4kukyoz2o4w2hVBwaOsDhWrE3OTlyTZ6Fk
	 A6GTW2NAo6omSRUJixcvro18GyfjdaXj3Hi6e6S4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 438/703] gpiolib: dont overwrite the entire flags field in gpiod_get_direction()
Date: Fri,  4 Dec 2026 19:05:37 +0900
Message-ID: <20261204100639.465287282@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 8ed87a9adf48703b5729f9d020eb15fa79ffb099 upstream.

gpiod_get_direction() snapshots desc->flags with READ_ONCE(), updates
FLAG_IS_OUT in the local copy and writes the whole word back with
WRITE_ONCE(). Any bit that a concurrent user sets or clears atomically in
between - for instance: FLAG_USED_AS_IRQ from gpiochip_lock_as_irq() - is
silently lost.

Update FLAG_IS_OUT with a single atomic assign_bit() directly on
desc->flags. The earlier READ_ONCE() snapshot is only used for the
open-drain check and stays.

Cc: stable@vger.kernel.org
Fixes: 2559f2e09211 ("gpio: reinforce desc->flags handling")
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261110-gpio-desc-flags-atomic-v3-1-2f463bce8086@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -469,8 +469,7 @@ int gpiod_get_direction(struct gpio_desc
 	if (ret > 0)
 		ret = 1;
 
-	assign_bit(GPIOD_FLAG_IS_OUT, &flags, !ret);
-	WRITE_ONCE(desc->flags, flags);
+	assign_bit(GPIOD_FLAG_IS_OUT, &desc->flags, !ret);
 
 	return ret;
 }


