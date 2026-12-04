Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379800;
	b=MUikF0ORSnUNMoZzxo8rhFwSp9DwR98iWw6GM4PZ9HJ0Hhbs5E5ec+SbPNkRzR9zSRrc
	 HkwB9Yw8HzTGjeMwJZK7aOgXjDvI95MTYG89TINjIxOuTiUWu8vZ2pVhKSfVyKTkTsqQJ
	 5SQ3Jrx6aygdWCbklCOfgCergG7Ki9L5kXIYrytfjtlRlPAgGQWKyYIfLg+OkCs/rIJAW
	 ZQc73zRIgJboMXzSm1g9Rc8LoGlnaMvlt7+b0HDHI8zE4NvfdSpT0rkV76IhHKyBw99/a
	 XjHTiIa8rRWLMjqBGKelK0oxUoix27b1UdSZaI11KA6QuKaziUcX7ADKxi7TNgX5IeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e8JD2ogrH5CLZXvbPOyf+TnuWrfu9QZopHP+Sf2NHDo=;
	b=2W5XsU1ANusiFQ6o0WFqbi4ny/ulZQuBZ8+8b9+/kuTTACTZgeamPHqxIH07HRSossp+
	 mIxtNuxer+/h7hdLhWqnmJzDhdqmohlKYYJFnNfDH74oB4cQB7i3hh1pikK4c2Gv3Q3Vb
	 Y7Rz7iCT5hrBUTRMx2cXlZzHt1VWVBdFha3vWa0q0xfd+kvG2cCmZ+8WHsJ+Fpg497XFd
	 jU5SNW1wCYQ2kq8Hf2FFKbUzTFbJ9dmPrK+9zBiqrKS4Xjp1JNj1N9/sbSzFQLVzFWFFp
	 fRr/AoXXKaVPmoaY8btkNpkkHHbGii/Pj9LdnF8mbI0p4l7z/64iSYECyRowBE8k/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhHpfsa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39626606A32C;
	Fri,  4 Dec 2026 10:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WhHpfsa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33C01F00897;
	Fri,  4 Dec 2026 10:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379800;
	bh=e8JD2ogrH5CLZXvbPOyf+TnuWrfu9QZopHP+Sf2NHDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WhHpfsa5Oa0lBVVRkUYyRib1nCxeG2WzBjAbCDDoEzPJQwrpWH+rX+kbBbhuOpHOo
	 C3Ad1i+DUKBQ23cG1jrDo5t/Xi+uD2PYueipEKsR+aDOuggRk9PED2niY0uC+H8AfJ
	 KhtxWSxBnDBYSTuZeK69KLSbOHkYBCIUk8DZaqjM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 065/555] watchdog: rz: Discard pm_runtime_put() return values
Date: Fri,  4 Dec 2026 19:01:48 +0900
Message-ID: <20261204100609.751959466@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit f52defa7b830abbba6b26df503ca42c0b2f20abe ]

Failing a watchdog stop due to pm_runtime_put() returning a negative
value is not particularly useful.

Returning an error code from pm_runtime_put() merely means that it has
not queued up a work item to check whether or not the device can be
suspended and there are many perfectly valid situations in which that
can happen, like after writing "on" to the devices' runtime PM "control"
attribute in sysfs for one example.  It also happens when the kernel is
configured with CONFIG_PM unset.

Accordingly, update rzg2l_wdt_stop() and rzv2h_wdt_stop() to simply
discard the return value of pm_runtime_put().

This will facilitate a planned change of the pm_runtime_put() return
type to void in the future.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
Link: https://patch.msgid.link/3340071.5fSG56mABF@rafael.j.wysocki
Stable-dep-of: ca800e625d18 ("watchdog: rzv2h: Use pm_runtime_put_sync()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzg2l_wdt.c | 4 +---
 drivers/watchdog/rzv2h_wdt.c | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/watchdog/rzg2l_wdt.c b/drivers/watchdog/rzg2l_wdt.c
index 11bbe48160ec9..0dfa94f48e2b6 100644
--- a/drivers/watchdog/rzg2l_wdt.c
+++ b/drivers/watchdog/rzg2l_wdt.c
@@ -132,9 +132,7 @@ static int rzg2l_wdt_stop(struct watchdog_device *wdev)
 	if (ret)
 		return ret;
 
-	ret = pm_runtime_put(wdev->parent);
-	if (ret < 0)
-		return ret;
+	pm_runtime_put(wdev->parent);
 
 	return 0;
 }
diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index c29c94f0b6295..2342e29962d23 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -140,9 +140,7 @@ static int rzv2h_wdt_stop(struct watchdog_device *wdev)
 	if (ret)
 		return ret;
 
-	ret = pm_runtime_put(wdev->parent);
-	if (ret < 0)
-		return ret;
+	pm_runtime_put(wdev->parent);
 
 	return 0;
 }
-- 
2.53.0



