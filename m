Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387621;
	b=EVRD6js47eHZK+amiT7+rx5gEpR6GaDsGV5QtfV/8O4KoRggtlKAwmvJ8HGHrGd0MtX8
	 wJeeXz9Hvv7qFbFdiHghRsnPV2yT2lLFsknnUkUmd2elioskm6e5q5eSoPd7O/6HgDNwW
	 XjBR62TwSLQ7D5v8vb2euPMcZFc15x7uBH/K7+1jAi0OrMutnyOHuAdoDtdaSIMrATE2s
	 EzfUKY8Bf+9/owJ1CxR3K6sTGr34p/18oTN8e95SRx6qrg63nRevLsalFplVqWEpX8B0n
	 sYe+v0Hh9RPKRjHd+xeTqfx+as9UDlAh213+xvmxI4mpWy8JYelhcVsQSLyt1hGcyOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DnqQRVzsBrNDGv8Wy8C6w4OWjOCPn+R7ffVTPNRrxPs=;
	b=Sxvz0fI8LgIMsaLxlAAuNHmvkVylEg7+I5ETUWtPpMkYiOsIcvdLjDIx3UuFuVUSK1N6
	 bUr7u+ERYAUFN1i3MquQrKeD6GZIP2ctN6nMzbhf9teCIkl3XgvxSpw/1FRpvVhC/vCJC
	 s+wgFaj6xHP0N/Le4oWdS54VigbAYHSs8b7IsbbdByktSYHHd4nbWaEbCWYBe3oHTg/ji
	 QQM3rzt04EgwSwdTeR+HEuLWDtwY4U2SQFlIgpJIJdm4+Y3na+y5tnz2/G9Ghe0Q+4iAH
	 LC7QjfJWd7cC6vUhA7KijZAQ64lsqsFSdW0B/rIVjU/7o4DvJgvT79BK3v3Nu9iLr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TGLEJSjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B7D606A322;
	Fri,  4 Dec 2026 12:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TGLEJSjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63AFD1F000C2;
	Fri,  4 Dec 2026 12:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387620;
	bh=DnqQRVzsBrNDGv8Wy8C6w4OWjOCPn+R7ffVTPNRrxPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TGLEJSjmEUp9T73CbX9CtF/LLqM+ieYJPwcLFHFed8zOVsB3TesTKLjGTSaW6NyNv
	 aXujV6in0XYyooHHRQfLJ4jHYHeqUXGiuwhbUVf8467OXzqtuMs3yf0wyvRa7uzqQt
	 FzBX2KuhMRcQu3Jw0OyjVkBBq0DLtCmzc+K8SAFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alison Schofield <alison.schofield@intel.com>,
	Li Ming <ming.li@zohomail.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0281/1059] cxl/port: Bound switch decoder target array access by nr_targets
Date: Fri,  4 Dec 2026 18:56:52 +0900
Message-ID: <20261204100651.553499653@linuxfoundation.org>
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

From: Alison Schofield <alison.schofield@intel.com>

[ Upstream commit 4e42c398af136d62fac8c19c9f410ec83a8dd34a ]

Switch decoder target lookups walk the target array using interleave
ways as the bound. The array is allocated with nr_targets entries, so a
decoder whose interleave ways exceeds nr_targets reads and writes past
the end of it. That happens during dport activation, during decoder
target population, and when userspace reads the target_list attribute.

Bounding by nr_targets alone is not correct either. Commit d6488fee6647
("cxl/port: Fix decoder initialization when nr_targets > interleave_ways")
moved target population to interleave ways precisely so that targets a
decoder does not use are left unpopulated. Neither field alone is a safe
bound, so add a helper that returns the minimum of the two and use it at
every walk of the target array.

Valid configurations keep interleave ways within nr_targets, so this is
not a behavior change for them.

Fixes: 40ba17afdfab ("cxl/acpi: Introduce cxl_decoder objects")
Fixes: d6488fee6647 ("cxl/port: Fix decoder initialization when nr_targets > interleave_ways")
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Link: https://patch.msgid.link/d7577652cc6d414e1de0ee4045d4d6b2808172ce.1786143520.git.alison.schofield@intel.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
[ sashal: Dropped the update_decoder_targets() hunk since that function is absent, and adapted decoder_populate_targets() to the older signature with target_map and write_seqlock. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/cxl/core/port.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/cxl/core/port.c b/drivers/cxl/core/port.c
index 302a7bc262068..fd29934c6cef9 100644
--- a/drivers/cxl/core/port.c
+++ b/drivers/cxl/core/port.c
@@ -125,20 +125,29 @@ static ssize_t target_type_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(target_type);
 
+/*
+ * Interleave ways selects how many targets a decoder uses, but the target
+ * array is only nr_targets long. Bound array access by both.
+ */
+static int cxlsd_nr_used_targets(struct cxl_switch_decoder *cxlsd)
+{
+	return min(cxlsd->cxld.interleave_ways, cxlsd->nr_targets);
+}
+
 static ssize_t emit_target_list(struct cxl_switch_decoder *cxlsd, char *buf)
 {
-	struct cxl_decoder *cxld = &cxlsd->cxld;
+	int nr_used = cxlsd_nr_used_targets(cxlsd);
 	ssize_t offset = 0;
 	int i, rc = 0;
 
-	for (i = 0; i < cxld->interleave_ways; i++) {
+	for (i = 0; i < nr_used; i++) {
 		struct cxl_dport *dport = cxlsd->target[i];
 		struct cxl_dport *next = NULL;
 
 		if (!dport)
 			break;
 
-		if (i + 1 < cxld->interleave_ways)
+		if (i + 1 < nr_used)
 			next = cxlsd->target[i + 1];
 		rc = sysfs_emit_at(buf, offset, "%d%s", dport->port_id,
 				   next ? "," : "");
@@ -1387,7 +1396,7 @@ EXPORT_SYMBOL_NS_GPL(cxl_mem_find_port, CXL);
 static int decoder_populate_targets(struct cxl_switch_decoder *cxlsd,
 				    struct cxl_port *port, int *target_map)
 {
-	int i, rc = 0;
+	int i, nr_used, rc = 0;
 
 	if (!target_map)
 		return 0;
@@ -1398,7 +1407,8 @@ static int decoder_populate_targets(struct cxl_switch_decoder *cxlsd,
 		return -EINVAL;
 
 	write_seqlock(&cxlsd->target_lock);
-	for (i = 0; i < cxlsd->cxld.interleave_ways; i++) {
+	nr_used = cxlsd_nr_used_targets(cxlsd);
+	for (i = 0; i < nr_used; i++) {
 		struct cxl_dport *dport = find_dport(port, target_map[i]);
 
 		if (!dport) {
-- 
2.53.0



