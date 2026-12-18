Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591129;
	b=j13BaJ1tv3w/+dPUGNJyjuIa0Ui3dI0tnfGokDnkpuZBOnFcT1E7eDaLN3La2/eYoiB4
	 5PpMY9K4S/5cPv0o0bnZGCCxK886usYvaLi2uphgXf8ugoUL4tMWn0lelIa2MU8712Dcn
	 FUbSGqQ9qgSGWiW7dQG9guE0/ndGkzb6Xvn0befCDk6issRwN4l3WkAdg/MzBI78xkgiU
	 vnTxEDNNQ7RYdOOXD0ZfLAsyrB35q5Pmv691E+v3hdPBaZR/Anp06ZHb01kL5wjdN3lgE
	 Z8wi0qRvd85ZmApvNdJW14ceo79iPtWV++0iHwdnsW6rUpaudU2dccwpBGTQ6scpF7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
	b=xshtmmVraRRsb3dUAF/SR0uTl4twTZB3maW5d9gmhONhP2517ra++GG0x+6PZfZ7ul64
	 4sYlPRdntxGtQ71HythqFcPHrduExAKZbGMF00O4ARsVEn4vfIvYp2a6yTbI24q5em93E
	 E1TUnKnG5jXSI8Lxi0E1OryjjgAJEeYeyZudfQ0DrFeaiH8aWjBtAPWAddlvubyzxQKSo
	 gJw+ODq/MEc+UiBl0KK+IefcvwNjbjwX2u6Tc8382hGLwjLlOkdz/HnzE1FgpKK8t1oLs
	 04Ju0Wc2nomBy3CiEgpjBUO//JmKthgpN3ttCju8yT29bmH15ibAmcZ8yoGzhhc8fsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7C2606A68B
	for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 10:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7C2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osdpCWq4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1286062f8f.3
        for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 02:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591127; x=1798195927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=osdpCWq4L/K30jz7ODvZaKgkOzOB+RttTyK9XFOm62qDJBg3NDhyomyfc26zXxbEQM
         XezxGcbNpXtifhTuQ2MnZu1V7d3ut0TJSGB3kolba8Qw0uZzvr6kafW14LH5V+jN6SAN
         t5tqrO7QWDtpLy0wm0dl5KekqBZZ/N+2asyjkH+XE+/4KBnJ6jXdcOHSWq6H8P+E8oYx
         9IxCuAzmnPJ4iZ3rlK6tYE/DqcEB97LaXTiZlRYJpqY5ZL7Z0wJLfbappEGqRbbG/H97
         y5iF8jQusJkdOjU4ndH9Eo0AiXU5aqLmBA3BUpG/omr3Xli3OKj3u7zj3sS91BMKtdDe
         ZRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591127; x=1798195927;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRwRXLM89UnoOEjo9EGn9AE3PBFxJ1gHBO963ekwGoI=;
        b=HL65FQBcu58EsV5X4eZHJ0qAbAZVijJ4bkmk9IpYmvlWGshpA1Z7U4UDen7zzHXvN2
         V7+cjca2ug/BdTwWsvMjbacr1XC8AVnqf9EL+Om3XOHjSzwxXIGz+rtZtlAOTEKQKT7E
         sOcz01VI3lXFjfAS5MJALpT8FwDIQr2upmsX+4b7vPZZaoRVsPYEzA8DR0tylxuapv3T
         GUFkC5XcoZuyB+TDlmDOhJSUk851S0w+swTd+drWYz0oTOlaTyW4Kvntsxhuzbq1Obqj
         dkTz8lrzYIN1lf2tFmyR+Knc7WD+lf+AARwHN7Ku4ifI/hReFSdIXsIOVt3wsqPBAtYr
         TvWA==
X-Forwarded-Encrypted: i=1; AL+hErF860CixABxlqdKhwtQfis/7lKH5MB5XszquLJ5+mCVOl6rIx/FK9qiGNc56qGeaqr1cZn0LIyii8I3Y+bIIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGql6l3wB4IZJ9zr5Rb7XQjLGiSYTBCKCkmCH2+fMOSakZkUQ5u
	bvc3Bvak1SVdacwdZQdRyCUirA4qlJMVJrOiXt8wlL6q+T19Tm49PytR
X-Gm-Gg: AZFdTZeLIMdqzGvmBK9SI8eE24EsBFc9puUUAIJMv3H+hU5kCbyMaceAo9IVHwtYV2S
	vDA1kCIJKjpBOp96hFrY9EvpVNUrzCkx1xp77XrkgsZNPR7Py4LdHzVMTIZ9e1x3Z8W7qfJsgwa
	hBZ7+9mBy8VQ64my9iLQYHdbvpr2/QhD5yJ3PiCAG7DU4TlF7CocoP8s4UUYLVEsylzg5rqZiod
	LBzY9yMX9KVfPrgZ7giAQkZ0BOskoi+/wuJssmiNBPhg208bMsAO0AaCv1kokpuAOBXUdGi/uNw
	FpRBnQVeUQdXVWbSalMp4GPlV9NY6FYqzKrK8861x6OeU3F8Cdu7k59zw0SNeKOGoFRK5bTv6yp
	8NHPz0v3B8f9VUQvEU4iEoXdxhTaxzZOsiW8SmQj22C97CLpYUnAew3fHAcZMONmeKuNymDspVC
	Rljw856QG4c1Eu8WmBEjgG9q/V2MIkbu8Op5LwMrRycToepfvXqLWWHzjHhbZSSMlzjDzxjaqf9
	ZOZUSWTfxFvFmG88je+xb8iS0n5oUFxGyn8mZ53eeIBKK5CQvECIX23Le0kWHF9nEvz7R8EAwKS
	JNBDVicC042rVJvki/G9X1VPTAgd4vMbPW7qTIJLbgqbgpUWRUdl7t0+Xk9GUptCZmgqpHCEJO7
	9FQ==
X-Received: by 2002:a05:6000:26cf:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4ec1efbc0a3mr8883007f8f.43.1797591126911;
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:06 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/6] efi: bgrt: add accessors for the boot graphics
Date: Fri, 18 Dec 2026 11:51:56 +0100
Message-Id: <20261218105200.1179158-3-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-embedded@vger.kernel.org
List-Id: <linux-embedded.vger.kernel.org>
List-Post: <mailto:linux-embedded@vger.kernel.org>
List-Help: <mailto:linux-embedded+help@vger.kernel.org>
List-Subscribe: <mailto:linux-embedded+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-embedded+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-embedded+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DRM splash client shows the boot graphics the firmware left behind,
and needs the image address and size, its offsets and the status bits.
Reading them from bgrt_tab and bgrt_image_size works with drm_client_lib
built in, but it can be a module, and neither is exported:

  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_tab' undefined!
  ERROR: modpost: drivers/gpu/drm/clients/drm_client_lib.ko: symbol 'bgrt_image_size' undefined!

Rather than export the data, add an accessor for each of them, exported
GPL only, with stubs in efi-bgrt.h for CONFIG_ACPI_BGRT=n so that users
need no #ifdef of their own. The variables stay global for
drivers/acpi/bgrt.c, and are only written by efi_bgrt_init(): mark them
__ro_after_init.

The table gives the image address as a u64. efi_bgrt_has_image() only
says yes when phys_addr_t can hold it, and the address and size are 0
when it says no, so that they never disagree on kernels with 32-bit
physical addresses.

Reported-by: Mario Limonciello <mario.limonciello@amd.com>
Closes: https://lore.kernel.org/dri-devel/5d7067de-97b7-4232-9cf6-e4b978696482@amd.com/
Suggested-by: Jani Nikula <jani.nikula@linux.intel.com>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/firmware/efi/efi-bgrt.c | 76 ++++++++++++++++++++++++++++++++-
 include/linux/efi-bgrt.h        | 39 ++++++++++++++++-
 2 files changed, 112 insertions(+), 3 deletions(-)

diff --git a/drivers/firmware/efi/efi-bgrt.c b/drivers/firmware/efi/efi-bgrt.c
index 1da451582812..8f5f5edf5ede 100644
--- a/drivers/firmware/efi/efi-bgrt.c
+++ b/drivers/firmware/efi/efi-bgrt.c
@@ -16,8 +16,8 @@
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
 
-struct acpi_table_bgrt bgrt_tab;
-size_t bgrt_image_size;
+struct acpi_table_bgrt bgrt_tab __ro_after_init;
+size_t bgrt_image_size __ro_after_init;
 
 struct bmp_header {
 	u16 id;
@@ -89,3 +89,75 @@ void __init efi_bgrt_init(struct acpi_table_header *table)
 out:
 	memset(bgrt, 0, sizeof(bgrt_tab));
 }
+
+/**
+ * efi_bgrt_has_image() - Whether the firmware left a boot graphic
+ *
+ * Return: true if the BGRT points at a BMP image, which efi_bgrt_init()
+ * checked and reserved, at an address that phys_addr_t can hold. The
+ * other accessors only mean something when it returns true.
+ */
+bool efi_bgrt_has_image(void)
+{
+	return bgrt_tab.image_address &&
+	       bgrt_tab.image_address == (phys_addr_t)bgrt_tab.image_address;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_has_image);
+
+/**
+ * efi_bgrt_image_address() - Physical address of the boot graphic
+ *
+ * Return: the address of the BMP image, or 0 if there is none.
+ */
+phys_addr_t efi_bgrt_image_address(void)
+{
+	return efi_bgrt_has_image() ? bgrt_tab.image_address : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_address);
+
+/**
+ * efi_bgrt_image_size() - Size of the boot graphic
+ *
+ * Return: the size of the BMP image, as its header gives it, or 0 if there
+ * is none.
+ */
+size_t efi_bgrt_image_size(void)
+{
+	return efi_bgrt_has_image() ? bgrt_image_size : 0;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_size);
+
+/**
+ * efi_bgrt_status() - Status field of the BGRT
+ *
+ * Return: the status byte. Bit 0 tells whether the image is still on
+ * screen and, since ACPI 6.2, bits 1-2 how far it has to be turned to show
+ * upright (ACPI_BGRT_ORIENTATION_OFFSET).
+ */
+u8 efi_bgrt_status(void)
+{
+	return bgrt_tab.status;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_status);
+
+/**
+ * efi_bgrt_image_offset_x() - Horizontal position of the boot graphic
+ *
+ * Return: the X offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_x(void)
+{
+	return bgrt_tab.image_offset_x;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_x);
+
+/**
+ * efi_bgrt_image_offset_y() - Vertical position of the boot graphic
+ *
+ * Return: the Y offset, in pixels, at which the firmware drew the image.
+ */
+u32 efi_bgrt_image_offset_y(void)
+{
+	return bgrt_tab.image_offset_y;
+}
+EXPORT_SYMBOL_GPL(efi_bgrt_image_offset_y);
diff --git a/include/linux/efi-bgrt.h b/include/linux/efi-bgrt.h
index e6cd51005633..1c287e5fd388 100644
--- a/include/linux/efi-bgrt.h
+++ b/include/linux/efi-bgrt.h
@@ -9,7 +9,14 @@
 void efi_bgrt_init(struct acpi_table_header *table);
 int __init acpi_parse_bgrt(struct acpi_table_header *table);
 
-/* The BGRT data itself; only valid if bgrt_image != NULL. */
+bool efi_bgrt_has_image(void);
+phys_addr_t efi_bgrt_image_address(void);
+size_t efi_bgrt_image_size(void);
+u8 efi_bgrt_status(void);
+u32 efi_bgrt_image_offset_x(void);
+u32 efi_bgrt_image_offset_y(void);
+
+/* The BGRT data itself; only valid if efi_bgrt_has_image(). */
 extern size_t bgrt_image_size;
 extern struct acpi_table_bgrt bgrt_tab;
 
@@ -21,6 +28,36 @@ static inline int __init acpi_parse_bgrt(struct acpi_table_header *table)
 	return 0;
 }
 
+static inline bool efi_bgrt_has_image(void)
+{
+	return false;
+}
+
+static inline phys_addr_t efi_bgrt_image_address(void)
+{
+	return 0;
+}
+
+static inline size_t efi_bgrt_image_size(void)
+{
+	return 0;
+}
+
+static inline u8 efi_bgrt_status(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_x(void)
+{
+	return 0;
+}
+
+static inline u32 efi_bgrt_image_offset_y(void)
+{
+	return 0;
+}
+
 #endif /* !CONFIG_ACPI_BGRT */
 
 #endif /* _LINUX_EFI_BGRT_H */
-- 
2.39.5

