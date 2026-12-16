Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434961;
	b=cH3yLkWAO1N3TGrJ6IEORicSdk7TfkUsKydNYX3thEVIkakMrBqe+yXSKpJyLgux3T7w
	 VLdA8qstIaSn1AgwpSSPoAKVAadcu0u/1gMQ2pnPi830Kt3/+n4ljYNs8Xolqj+iGc4OT
	 UhwcWW7IN6nOQLBvlGVtDt7jnoY6U1d8GR6toyazm5jA8tA0Pr0tK6nKooHlwzwo5FpLR
	 A1DXdwoSmFY7fGWJe0CZrNysAxlj/sQjlfsU621lMS/qIWbvsC1AYn5g5WgAAMqapZ+O9
	 gXJ/7JN916P3kBV2cz6yqvIW8bOl8nQPhAiD7i+mBrmr2+Gkrkg11yLb4klfXrZlngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q8NcG0Y3lTH56fgQuXnIDtH+ifgW0iJdo5jvRYG03Sc=;
	b=vp9iimi0LfpOni10VrxVIML1y3KI7nI3FTuuY9T6/0WYqqXHD3P0gNJqb5yZlvXqTwJW
	 NjNnJTf8WbVNIk+k81imkyN6ZHW4YQjinJbF3Sfwy9zGUYer0Pz4RmMvMakolZLm05jST
	 SzZzzJ5jWC9tQCnm/tRvaGKrY0OHvC+Revg88rMXtL4uAqYy/AJxa/NM8BnUNcE9kfGIA
	 3RKTwqBCxglTm20VN1K/7lALC0Wz5zWoKb3zE0OTDqYcudbPD95Nx4MtuM5ZmEPL35IrQ
	 orBSIHdqfJMQuRVfGXNjIEQshpQZec7cI0vC/3zq2S9HT6Ja0oy+wrqyTu7wqTdve3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhWiJFK4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22139606A322;
	Wed, 16 Dec 2026 15:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhWiJFK4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A461F01565;
	Wed, 16 Dec 2026 15:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434961;
	bh=Q8NcG0Y3lTH56fgQuXnIDtH+ifgW0iJdo5jvRYG03Sc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nhWiJFK41Bj5C6FHRxde7qQy09TqcxWg490XmZx91ZoGx1bD8/Ej3VVPfyyJqabio
	 CAzRYiKN6ek2z9V98KifA4d1H9QZRKgnBdVm7NzaQiiApqt4CtCjYmqVrA8LYNQqHA
	 QlVSPP9TS81EScpQCF6Tpc0TYm8ZSvFiuQBjgJqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	=?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>,
	Aveline Noir <jm5905938@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0529/1124] hwmon: (coretemp) Fix missing sensors with uneven core counts
Date: Wed, 16 Dec 2026 15:44:30 +0100
Message-ID: <20261216145355.737376769@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Aveline Noir <jm5905938@gmail.com>

commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360 upstream.

topology_num_cores_per_package() returns the core count of the package
with the lowest APIC ID. If another package has more cores, e.g. because
the BIOS disabled cores on only one CPU, the extra cores get no
temperature sensors and "Adding Core N failed" is logged.

Use num_possible_cpus() as the limit instead, and allocate the array
with kvzalloc_objs() so large systems don't need a high-order
allocation.

Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Link: https://patch.msgid.link/20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/coretemp.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 96d57fe12de6..936c16310c10 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -491,9 +491,10 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 	struct temp_data *tdata;
 
 	if (!pdata->core_data) {
-		int nr_cores = topology_num_cores_per_package();
+		/* Packages can have different numbers of cores */
+		int nr_cores = num_possible_cpus();
 
-		pdata->core_data = kzalloc_objs(struct temp_data *, nr_cores);
+		pdata->core_data = kvzalloc_objs(struct temp_data *, nr_cores);
 		if (!pdata->core_data)
 			return NULL;
 		pdata->nr_cores = nr_cores;
@@ -531,7 +532,7 @@ static void destroy_temp_data(struct platform_data *pdata, struct temp_data *tda
 {
 	if (is_pkg_temp_data(tdata)) {
 		pdata->pkg_data = NULL;
-		kfree(pdata->core_data);
+		kvfree(pdata->core_data);
 		pdata->core_data = NULL;
 		pdata->nr_cores = 0;
 	} else {
@@ -659,7 +660,7 @@ static void coretemp_device_remove(int zoneid)
 	struct platform_data *pdata = platform_get_drvdata(pdev);
 
 	ida_destroy(&pdata->ida);
-	kfree(pdata->core_data);
+	kvfree(pdata->core_data);
 	kfree(pdata);
 	platform_device_unregister(pdev);
 }
-- 
2.56.1



