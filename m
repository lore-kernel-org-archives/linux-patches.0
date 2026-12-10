Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911886;
	b=RTUWMfuZPojWTNKHJdVuD6h5SAryyYc68vU5cjE/oVqAm8beUOQQczqaBXy95hOBscuH
	 LHxAb7Acpcsra/IE9HfPhS16FQHsRhmjO5xN7x4CJRY3qcgjmqjeAbjfcJltKKsvCMwCC
	 FVgg7SkviqhuvlQY7VV0rQchXehUYMBWvzTTs0gapyPuqJQvKpvhWmwRFRxn+Jh9LFm0X
	 UFgBbiR+yXEuuUcEvOrUThMNdTQRk5PLJUDMKE9S2EzolsL05ND9EL7jocdqKNDbe/aoK
	 ZLG0LglQnksEtSn04QndfFzO/rF94zkBveRPpfN/g/p9xv4RjDayPkzlNQyrrkFCZRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M0/uaWqE7fqpWHlaaKRP3ZwUEDc9n/k1Fkn/fYO7Qmc=;
	b=FTQ1oVfJQwh8McT2tcxSEz2Ya6dWCDjIqeaJSLYGGpMNkfm+5ibjbNwDVKeQnLGbo+P5
	 bhFIpsxH3SrttOb7iUmqYRr8sB9IqPe9QUhSbC9CwcO/NTzq+py7PGY9lwa1R0OUbslsK
	 U8kwXCT1sgkZoNZhLJoHswsLcxKJqZNynZMsAvMbVom8oCkxGP0QO6hgfSkxrjLDKLog2
	 vFx+5wVgwsNhW5naZwVhaQoqkALHLY75cJW7NNK9wvrLS5pybDD0G2GrHwcYRPPqx79I4
	 2HEGusWq66YhECMz87TeslkrM+Lt+6himixUpG/xSduRWbck0o4Nqnhrsax1cDwkhgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdDASq4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A0606A31A;
	Thu, 10 Dec 2026 14:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YdDASq4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64A31F0092B;
	Thu, 10 Dec 2026 14:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911886;
	bh=M0/uaWqE7fqpWHlaaKRP3ZwUEDc9n/k1Fkn/fYO7Qmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdDASq4irFaQyFVBneacBfcCtIVZ0O0LdZe+wulUlOaSbDI4wq7QxNRvTi3o/S31n
	 NVnuuc7TiM8Ci5yfaB5WqPP1TQ91lgONDET2B/IVs4MQw00nXmVBbnInKtGTrjs+R1
	 eBJMk3RyCnxNe4lBbpucILkdX7Mo95njEuE23rl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mario Limonciello <mario.limonciello@amd.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.18 118/588] ACPI: utils: Ignore leading root scope prefix in string _UID match
Date: Thu, 10 Dec 2026 14:33:10 +0100
Message-ID: <20261210134035.095876892@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Mario Limonciello <mario.limonciello@amd.com>

commit 3107a9a3241d6b585cbc08c7035b03fa44e9fb94 upstream.

Firmware may express an ACPI namespace path used as a _UID with or
without the leading root scope character ('\'). For example, an AMD
IVRS IVHD ACPI HID device entry may carry a character UID of
"\_SB.MHSP" while the corresponding device's _UID evaluates to
"_SB.MHSP" (or vice versa).  This semantic difference is due to how
Windows PnP enumerates and uses devices.

acpi_str_uid_match() compared the two strings verbatim, so such
entries failed to match on the UID even though they refer to the same
object. In the AMD IOMMU case (get_acpihid_device_id()) this caused
the exact HID+UID match to be missed and the code to fall through to
the HID-only path, spuriously raising a FW_BUG.

Skip a single leading '\' on either string before comparing so that
paths that differ only by the root scope prefix are treated as a
match. The integer _UID path is unaffected.

[ rjw: It is sad that making this change needed to be considered at all.
  That being said, it is also rather unlikely that someone will use a
  leading backslash as the only difference to distinguish one UID
  string from antother, so this change is unlikely to break anything. ]

Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
[ rjw: Added separator line to a kerneldoc comment ]
[ rjw: Droppend Link: tag with a limited access target ]
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/acpi/acpi_bus.h |   14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

--- a/include/acpi/acpi_bus.h
+++ b/include/acpi/acpi_bus.h
@@ -895,7 +895,15 @@ static inline bool acpi_str_uid_match(st
 {
 	const char *uid1 = acpi_device_uid(adev);
 
-	return uid1 && uid2 && !strcmp(uid1, uid2);
+	if (!uid1 || !uid2)
+		return false;
+
+	if (*uid1 == '\\' && uid1[1])
+		uid1++;
+	if (*uid2 == '\\' && uid2[1])
+		uid2++;
+
+	return !strcmp(uid1, uid2);
 }
 
 static inline bool acpi_int_uid_match(struct acpi_device *adev, u64 uid2)
@@ -922,6 +930,10 @@ static inline bool acpi_int_uid_match(st
  *
  * Matches UID in @adev with given @uid2.
  *
+ * If both the UID in @adev and @uid2 are strings, they are compared
+ * after optionally skipping a leading backslash ('\') if the given
+ * string contains additional characters.
+ *
  * Returns: %true if matches, %false otherwise.
  */
 #define acpi_dev_uid_match(adev, uid2)					\


