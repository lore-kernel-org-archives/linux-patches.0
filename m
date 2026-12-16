Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435129;
	b=T+Zi7iwGHatzRhlGWNmfr02K+QHzLzz77PMYn8zEok5tae2BfjSZeK/OH8MM0B9iEji9
	 6ik8MwKZVXkytaiuQ2voD6dmW2Ekbi3lbG2sPUjxU1fhMXG/qOaeDBdYNihkLqcJoLNr3
	 o4w1Iz0XtJX8VUHZGgE1U+dFvHf7Etfy19lEQl5BErQq3ob0adti+z7XWA+0WYO4olFVX
	 mZVx9nRdLb/0wwnQRB0loU1vWpIT95BppOF8mlTMJs3QNw6jPzuXVOt8Edo+QhFO+Q2v9
	 Kx4w++Jzd+EjoeRUu42gW14QlImTCTqZfVD94sp7ppzJQzhpIxovhW8QvaW0MhIAPag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P13R3w4uxK8i/4PUuWSvabnmwoL6bKHpO1Mv7HkyTEU=;
	b=pVgO2/EmdZiZ7MF88POIYkn8Z6PLG6gHvfkwXlf00K9V3771ohWeygrzpkPhl6srXEKT
	 hFhveFDfB7ZSfs9AICSST0/8ZiLuV/Wl9LX2agIlpEOperMQlyXLYW8OArkDcbTWkz9nM
	 JzXMPmTAqn7fUDCkYHEzljeBpIQRfjvnoG7NHcvi9KObJzP3gonW6DTqdQd5buJyKrrRq
	 /sgyUkdDoTMT6AEneNHGi962B9fKQ6QrmEfQHvxYJkMtzZWNp7vblu+KQi2LQLTMAXi10
	 BQ8fGPEL1ImPrK0tW6Fzlh+p4h/+ozOAar+V4CSW7jI/sxZqULvw1CYhPEG8tJ/qtuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kas1UiCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B12606A31D;
	Wed, 16 Dec 2026 15:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kas1UiCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8465D1F00936;
	Wed, 16 Dec 2026 15:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435129;
	bh=P13R3w4uxK8i/4PUuWSvabnmwoL6bKHpO1Mv7HkyTEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kas1UiCrg+HFqRndFHGd/624UX+rXNBd7uWYvjRshVMVRDOq8uSgPDTt/hKNPjvRr
	 hw3at17Ahn15BELC00tjdbS9JtrR9elgxwOgfv9F9uE2UTvRVLLfCPF8KYpnhZp5u2
	 MSde6wx/7Wl8TsCoySwSRblOdCtHGj/8tqZuiuwo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0591/1124] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Wed, 16 Dec 2026 15:45:32 +0100
Message-ID: <20261216145357.404938598@linuxfoundation.org>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

commit b7ec917b515d0d3cdafc248d7b823b408ee1181c upstream.

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
Link: https://patch.msgid.link/20261126124751.3184158-1-l1za0.sec@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2603,6 +2603,7 @@ static int lineinfo_changed_notify(struc
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 


