Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384552;
	b=GPfuRhLGuU3BI28aUU4oNPVoiEK1jYb2HhDKHX/AiTdIjoEuP5v0V5ozNFKdZQKPiW7N
	 yLgl+D9OeErQjhjmj3lV93WhRJQCVfyQAS9TUleLLGuSAe/+IBGc1IMZo4iIY60o9zoYv
	 X89mvTYNcayJGR9Ft/DeIpSGP09nvUGbtqe5euJ9cJ71SPfeHWtvUwSQ0VK6hQ20cbP+v
	 V+XB/kgRq3zyFXbA8PPJxrrPcduIi5gVdC6k1VhvPPkLNZgbt7ejTnBluF91Y0L+ycMYP
	 Ot5LKhw6mBbbMxQscaAYP3BdNLme1Y1N/mohHMgJok7hOziFYD+y3KaSneaeKqM+MGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VrbeYjE8t3pG1cLRQO73CFnDQCDJf7J5c68L6UziHK0=;
	b=kAA7oonjNcVMBMANoKWNftUHX7cB2z4wagB7nJBQ8srJ9GRdSm6EIRdvXEr1Pj924Vrf
	 0TTDQ3BDYoq3FA82PQq9iUKOjLKvWGIYl2sLpCC/ynfNCbxtFi0wXK3F6nzbRpNKAkkXV
	 2xef0R1xMUmCva0uQq4Y2gXFjnaxYw0vL5Nn2GGMoWbMD7c1a6CV3fva7TT5D6x6mHt4g
	 eTBXR0BZ8T46BUmxcr2Z042eK/JjgP7PXrjppvqtYuf8euzvrU+YZkcmKp2IpZgjgCD5x
	 mtAzsnh7/DnfP5zcb+cP81JYsUkZZ26QaPIIXdm4lBj4KyQb9BTUaYBe7clvWdsJUdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oyLotdae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89F5606A32C;
	Fri,  4 Dec 2026 11:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oyLotdae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4AD1F000C2;
	Fri,  4 Dec 2026 11:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384552;
	bh=VrbeYjE8t3pG1cLRQO73CFnDQCDJf7J5c68L6UziHK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oyLotdaeIVzpPv5190/nD4+IAE4yUHiW1WNRGc7RR8hQweFX/QArhbzvZyI9CnRuf
	 ZIDO0ZAFqLbyboVWNkfywdmDlOJ3hAh8MjTpHXchsZI2pPErAAab+zlTl49yTrdUak
	 WfnYmvd/ikyzCugxNQvb1H3mTO16GERlJDipo3oQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.6 0157/1167] ACPI: scan: Print the offline failure message in acpi_bus_offline()
Date: Fri,  4 Dec 2026 18:53:04 +0900
Message-ID: <20261204100706.171664361@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

[ Upstream commit b9ea1e921c2721546f53270cffdc6866e20576dd ]

When a physical node of an ACPI device being hot-removed cannot be
offlined, acpi_bus_offline() passes the physical device back to
acpi_scan_try_to_offline() through ret_p and the latter prints
"Offline failed." for it after the namespace walk.  By then
physical_node_lock is not held anymore, so the device may have been
unbound from its ACPI companion and freed in the meantime.

Print the message in acpi_bus_offline() when device_offline() fails in
the second pass, while physical_node_lock keeps the device bound to its
ACPI companion and so the reference taken by acpi_bind_one() is still
held.  acpi_scan_try_to_offline() only needs to know that something
could not be offlined, so pass the ACPI device back through ret_p
instead, like in the "Offline disabled." case.

Fixes: 303bfdb1a14d ("ACPI / scan: Add second pass of companion offlining to hot-remove code")
Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Link: https://patch.msgid.link/20261029034507.2721580-2-sashal@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/scan.c b/drivers/acpi/scan.c
index 73f2fc472b596..b6f8aed3706e7 100644
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@ -164,8 +164,9 @@ static acpi_status acpi_bus_offline(acpi_handle handle, u32 lvl, void *data,
 		if (ret >= 0) {
 			pn->put_online = !ret;
 		} else {
-			*ret_p = pn->dev;
+			*ret_p = &device->dev;
 			if (second_pass) {
+				dev_warn(pn->dev, "Offline failed.\n");
 				status = AE_ERROR;
 				break;
 			}
@@ -234,7 +235,6 @@ static int acpi_scan_try_to_offline(struct acpi_device *device)
 					 (void **)&errdev);
 
 		if (errdev) {
-			dev_warn(errdev, "Offline failed.\n");
 			acpi_bus_online(handle, 0, NULL, NULL);
 			acpi_walk_namespace(ACPI_TYPE_ANY, handle,
 					    ACPI_UINT32_MAX, acpi_bus_online,
-- 
2.53.0



