Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388166;
	b=1ETXjOMZ66ShJ3vzJXBAgPgxk6amFWmPnsIhfRPfrGsnSbhbe9hgoiF1fW3650ilPNDU
	 dlRtKARK7NWaZndCPvxsEKrd0goNtR7T577hvxu57HZbaE2hD5Tk2efhoCsrNb3hEs8dZ
	 zDmGULUle7ve8oZSJWCemmMrEYV0ZqhaFbT/Eptgp4E/pjyF3vZJOodDpzI0Ud4UK2Ogz
	 aedCD+Rl4kPGK+LVaxdC0/10aNrxa4xoiDwpsT7hDcgDBpRfHzjd6w0F+PHAUDbKQG/iJ
	 7eNd71dywpEsNMxoG0k8YxUlFSzTCAtTDn2DS1NOQdGpTz7Y7jj/JNDb7HP7pO5jqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WYe0VTrfD6x8OXMlyjapgCQtmFeZYARcF07Mt4tc2ig=;
	b=rrsN9D/0hJpdHoCy4HUGXEnEAqGo0JHjDkQi8tobKAhAEVsl26QsslSlhTakbu2EbUjp
	 vYKBBHEc/ONnbnrBqp+2FlmFZHo1aqr1pOko2F1UJlWRf9L4+LQFXEo/MXztMcU3JuNUW
	 Eg3IK9bjSZ7RkUI3dBiwAHMe3RS949CGaGTJlwUp/lCD0XwZDVCLtpf1BWblcOQqIJRFr
	 Jy/8q4fq9y8xOFydkxDIMj5sAShLdC1Pit0UAdK55OBjPF8/whuVw2S+q3tlZ5C9BpFHP
	 hqTxxYqu9gAcY27KFSiv0ed11XuCP1uR9DWT7rm8UfDDhnPFzD381Z3DORbNtwH93uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=voWW3Uvo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A4D606A322;
	Fri,  4 Dec 2026 12:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=voWW3Uvo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636E41F000C2;
	Fri,  4 Dec 2026 12:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388166;
	bh=WYe0VTrfD6x8OXMlyjapgCQtmFeZYARcF07Mt4tc2ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=voWW3Uvo781dNLsBQRUGsh5pkb53kTHGa9ileyAyxziS9WVf2rGwzKsbIe6PNSXKr
	 FwlURuUk4p2WZWdl55gJZoPnaDw8KjLJSDYBPC20j+UQ743fkl6tINWUr5PkJltRYB
	 EbS2n4+2tUe3l30v9wmT8oxky/NTHic5ca6Rlcvc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brian Norris <briannorris@chromium.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.1 0510/1059] PM: runtime: Update last_busy in rpm_resume() for active devices
Date: Fri,  4 Dec 2026 19:00:41 +0900
Message-ID: <20261204100657.459008557@linuxfoundation.org>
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

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

commit 55b2b8af704f845e01fa2f31ee259b07641ce3a9 upstream.

Setting an autosuspend delay for a device can be expected to cause a
runtime suspend of the device after calling, say, pm_runtime_put() to
be deferred, so the time between the last successful attempt to resume
the device and its subsequent suspend is at least equal to the
autosuspend delay.

However, that expectation is only met after the device has been actually
resumed in rpm_resume() by invoking its runtime resume callback.  If the
runtime PM status of the device is already "active" when rpm_resume()
runs for it, the device's last_busy timestamp is not updated which may
allow a subsequent pm_runtime_put() invocation (or similar) to suspend
it right away.

This is arguably inconsistent and confusing, so make rpm_resume() also
update the device's last_busy timestamp when it finds that the device is
already "active" and it is about to return 1 early.

Fixes: 56f487c78015 ("PM / Runtime: Update last_busy in rpm_resume")
Link: https://lore.kernel.org/linux-pm/CAJZ5v0jTX1FgeS9FCV=+V4uacSgLQBVsSPnU27ybgUGg57GUOA@mail.gmail.com/
Reported-by: Brian Norris <briannorris@chromium.org>
Cc: All applicable <stable@vger.kernel.org>
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Tested-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/13032301.O9o76ZdvQC@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/base/power/runtime.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -797,6 +797,12 @@ static int rpm_resume(struct device *dev
 		pm_runtime_deactivate_timer(dev);
 
 	if (dev->power.runtime_status == RPM_ACTIVE) {
+		/*
+		 * The attempt to resume the device means that it is needed for
+		 * something, so update its last_busy timestamp as in the case
+		 * in which it actually resumes below.
+		 */
+		pm_runtime_mark_last_busy(dev);
 		retval = 1;
 		goto out;
 	}


